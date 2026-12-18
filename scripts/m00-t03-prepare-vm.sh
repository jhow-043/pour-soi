#!/usr/bin/env bash
set -euo pipefail
umask 077

roles=(poursoi-impl poursoi-review)
account_label='Pour-soi M00-T03 lab'
lab_home=/home
branch=chore/m00-t03
ref=refs/heads/$branch

fail() { printf 'Error: %s\n' "$*" >&2; exit 1; }

usage() {
    cat <<'EOF'
Usage: m00-t03-prepare-vm.sh check-package BUNDLE SHA256 COMMIT
       m00-t03-prepare-vm.sh prepare BUNDLE SHA256 COMMIT
       m00-t03-prepare-vm.sh verify
       m00-t03-prepare-vm.sh session-check
       m00-t03-prepare-vm.sh toolchain
EOF
}

require_vm() {
    local ID VERSION_ID
    source /etc/os-release
    [[ $ID == debian && $VERSION_ID == 13 && $(uname -m) == x86_64 ]] ||
        fail 'Use a Debian 13 x86_64 guest.'
    local container vm
    container=$(systemd-detect-virt --container) || [[ $container == none ]] ||
        fail 'Could not determine container status.'
    vm=$(systemd-detect-virt --vm) || fail 'Run inside a virtual machine.'
    [[ $container == none && $vm != wsl ]] || fail 'Run inside a VM, outside WSL and containers.'
    if findmnt -ln -t vboxsf,9p,virtiofs,cifs,smb3,nfs,nfs4,fuse.sshfs >/dev/null; then
        fail 'Disconnect host or remote filesystem shares before provisioning the guest.'
    fi
}

check_inputs() {
    local bundle=$1 digest=$2 commit=$3
    [[ -f $bundle && ! -L $bundle ]] || fail 'Expected a regular bundle file.'
    [[ $digest =~ ^[0-9a-f]{64}$ ]] || fail 'Expected a lowercase SHA-256 checksum.'
    [[ $commit =~ ^[0-9a-f]{40}$ ]] || fail 'Expected the full commit SHA.'
}

check_hash() {
    local actual
    actual=$(sha256sum <"$1") || fail 'Could not read the bundle.'
    [[ ${actual%% *} == "$2" ]] || fail 'Bundle SHA-256 mismatch.'
}

clean_git() {
    env -i PATH=/usr/bin:/bin LC_ALL=C GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null \
        git "$@"
}

check_bundle() {
    local bundle=$1 digest=$2 commit=$3 scratch=$4 heads
    check_hash "$bundle" "$digest"
    heads=$(clean_git bundle list-heads "$bundle") || fail 'Invalid Git bundle.'
    [[ $heads == "$commit $ref" ]] ||
        fail 'Bundle must contain exactly the expected SHA and ref.'
    clean_git init -q --bare --template= "$scratch/objects.git"
    clean_git -C "$scratch/objects.git" bundle verify "$bundle"
    clean_git -C "$scratch/objects.git" -c protocol.file.allow=always \
        fetch -q --no-tags "$bundle" "$ref"
    local commit_object
    commit_object=$(clean_git -C "$scratch/objects.git" rev-parse --verify 'FETCH_HEAD^{commit}')
    [[ $commit_object == "$commit" &&
        $(clean_git -C "$scratch/objects.git" rev-parse FETCH_HEAD) == "$commit" ]] ||
        fail 'The bundle ref must point directly to the expected commit.'
    clean_git -C "$scratch/objects.git" fsck --full --no-reflogs "$commit"
}

ensure_packages() {
    local packages=(ca-certificates curl git gh jq libstdc++6 openssh-client perl python3
                    tar xz-utils gzip util-linux)
    local absent=() package status
    for package in "${packages[@]}"; do
        status=$(dpkg-query -W -f='${db:Status-Status}' "$package" 2>/dev/null) || status=
        [[ $status == installed ]] || absent+=("$package")
    done
    if (("${#absent[@]}" > 0)); then
        apt-get update
        apt-get install -y --no-install-recommends "${absent[@]}"
    fi
}

as_role() {
    local user=$1
    shift
    (cd / && env -i PATH=/usr/sbin:/usr/bin:/sbin:/bin LC_ALL=C runuser -u "$user" -- "$@" 9>&-)
}

private_dir() {
    local path=$1 user=$2
    [[ -d $path && ! -L $path &&
        $(stat -c '%u:%g:%a' -- "$path") == "$(id -u "$user"):$(id -g "$user"):700" ]] ||
        fail "Expected a private directory owned by $user at $path."
}

check_account() {
    local user=$1 mode=${2:-verify} record name uid gid label home shell status policy
    record=$(getent -s files passwd "$user") || fail "Missing local lab account: $user."
    IFS=: read -r name _ uid gid label home shell <<<"$record"
    [[ $name == "$user" && $uid -ge 1000 && $gid -ge 1000 &&
        $label == "$account_label" && $home == "$lab_home/$user" && $shell == /bin/bash ]] ||
        fail "Unexpected local account settings for $user."
    [[ $(id -Gn "$user") == "$user" ]] || fail "Unexpected group membership for $user."
    status=$(passwd -S "$user")
    [[ $status == "$user L "* ]] || fail "The password for $user must remain locked."
    if command -v sudo >/dev/null; then
        local sudo_status=0 denial="^User $user is not allowed to run sudo on [[:alnum:]_.-]+\.$"
        policy=$(LC_ALL=C sudo -n -l -U "$user" 2>&1) || sudo_status=$?
        if [[ $policy == *"User $user may run the following commands"* ]]; then
            fail "A sudo rule applies to $user."
        fi
        # Debian can return success after printing an explicit denial for the listed user.
        [[ $sudo_status -le 1 && $policy =~ $denial ]] ||
            fail "Could not verify sudo denial for $user."
    fi
    if [[ $mode == prepare && ! -e $home && ! -L $home ]]; then
        install -d -m 700 -o "$user" -g "$user" -- "$home"
    fi
    private_dir "$home" "$user"
}

ensure_account() {
    local user=$1 skeleton=$2 home=$lab_home/$1
    if ! getent passwd "$user" >/dev/null; then
        [[ ! -e $home && ! -L $home ]] || fail "Refusing to adopt an existing home: $home."
        ! getent group "$user" >/dev/null || fail "Refusing to adopt an existing group: $user."
        useradd --create-home --home-dir "$home" --shell /bin/bash --user-group \
            --comment "$account_label" --skel "$skeleton" --key HOME_MODE=0700 "$user"
    fi
    check_account "$user" prepare
    if [[ ! -e $home/work && ! -L $home/work ]]; then
        as_role "$user" install -d -m 700 -- "$home/work"
    fi
    private_dir "$home/work" "$user"
}

ensure_clone() {
    local user=$1 bundle=$2 commit=$3 workspace=$lab_home/$1/work
    local clone=$workspace/pour-soi
    if [[ ! -e $clone && ! -L $clone ]]; then
        as_role "$user" bash -c '
            set -euo pipefail
            umask 077
            cd -- "$1"
            clone_stage=$(mktemp -d .clone.XXXXXXXX)
            trap '\''rm -rf -- "$clone_stage"'\'' EXIT
            GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null \
                git -c protocol.file.allow=always clone --template= --no-tags \
                --branch "$2" -- "$3" "$clone_stage"
            git -C "$clone_stage" remote remove origin
            git -C "$clone_stage" config --local user.useConfigOnly true
            mv -T --no-clobber -- "$clone_stage" pour-soi
            [[ ! -e $clone_stage ]]
        ' bash "$workspace" "$branch" "$bundle"
    fi
    private_dir "$clone" "$user"
    private_dir "$clone/.git" "$user"
    if ! as_role "$user" git -C "$clone" merge-base --is-ancestor "$commit" HEAD 2>/dev/null; then
        local candidate_ref=refs/pour-soi/candidates/$commit
        if ! as_role "$user" git -C "$clone" cat-file -e "$commit^{commit}" 2>/dev/null; then
            as_role "$user" git -C "$clone" -c protocol.allow=never -c protocol.file.allow=always \
                fetch --no-tags --no-write-fetch-head --no-auto-maintenance \
                --no-recurse-submodules "$bundle" "$ref"
        fi
        as_role "$user" git -C "$clone" merge-base "$commit" HEAD >/dev/null ||
            fail "The clone for $user has no common history with the supplied commit."
        if [[ $(as_role "$user" git -C "$clone" rev-parse --verify --quiet "$candidate_ref") != \
            "$commit" ]]; then
            as_role "$user" git -C "$clone" update-ref "$candidate_ref" "$commit" ''
        fi
        printf 'Preserved the checkout for %s. Candidate available at %s.\n' \
            "$user" "$candidate_ref"
    fi
}

verify_roles() {
    local user peer home
    [[ $(id -u "${roles[0]}") != "$(id -u "${roles[1]}")" ]] || fail 'Role UIDs must differ.'
    [[ $(id -g "${roles[0]}") != "$(id -g "${roles[1]}")" ]] || fail 'Role GIDs must differ.'
    for user in "${roles[@]}"; do
        check_account "$user"
        home=$lab_home/$user
        private_dir "$home/work" "$user"
        private_dir "$home/work/pour-soi" "$user"
        private_dir "$home/work/pour-soi/.git" "$user"
        as_role "$user" test -r "$home/work/pour-soi/.git/config"
        as_role "$user" test -w "$home/work/pour-soi"
        for peer in "${roles[@]}"; do
            [[ $peer != "$user" ]] || continue
            if as_role "$user" test -r "$lab_home/$peer/work/pour-soi/.git/config" ||
                as_role "$user" test -w "$lab_home/$peer/work/pour-soi"; then
                fail "Cross-role access from $user to $peer."
            fi
        done
        printf 'PASS: private clone, separate identity and no cross-role access for %s\n' "$user"
    done
}

session_check() {
    local user var path key
    user=$(id -un)
    [[ $user == "${roles[0]}" || $user == "${roles[1]}" ]] || fail 'Use a lab account.'
    [[ ${HOME:-} == "$lab_home/$user" ]] || fail 'Unexpected home in this session.'
    for var in GH_TOKEN GITHUB_TOKEN GH_ENTERPRISE_TOKEN GITHUB_ENTERPRISE_TOKEN GH_CONFIG_DIR \
        SSH_AUTH_SOCK SSH_AGENT_PID GPG_AGENT_INFO GNUPGHOME WSL_INTEROP WSLENV \
        DOCKER_HOST GIT_ASKPASS SSH_ASKPASS \
        GIT_SSH GIT_SSH_COMMAND VSCODE_GIT_ASKPASS_NODE VSCODE_GIT_IPC_HANDLE \
        GIT_CONFIG GIT_CONFIG_COUNT GIT_CONFIG_PARAMETERS GIT_DIR GIT_WORK_TREE \
        GIT_COMMON_DIR GIT_CONFIG_GLOBAL GIT_CONFIG_SYSTEM \
        HTTP_PROXY HTTPS_PROXY ALL_PROXY http_proxy https_proxy all_proxy \
        GIT_TRACE GIT_TRACE_CURL GIT_TRACE2 GIT_TRACE2_EVENT GIT_TRACE2_PERF; do
        [[ ! -v $var ]] || fail "Unexpected credential or host channel in the session: $var."
    done
    for path in "$HOME/.git-credentials" "$HOME/.netrc" "$HOME/.config/gh/hosts.yml" \
        "${XDG_CONFIG_HOME:-$HOME/.config}/gh/hosts.yml" \
        "${XDG_CONFIG_HOME:-$HOME/.config}/git/credentials" "$HOME/.ssh/config" \
        "$HOME"/.ssh/id_* /var/run/docker.sock; do
        [[ ! -e $path && ! -L $path ]] || fail 'Found a credential file or host socket.'
    done
    cd -- "$HOME/work/pour-soi"
    private_dir "$PWD/.git" "$user"
    key='^(credential(\..*)?\.helper|core\.(sshcommand|askpass)|url\..*\.(insteadof|pushinsteadof)'
    key+='|http(\..*)?\.(extraheader|cookiefile|proxy))$'
    command -p git config --list --name-only >/dev/null ||
        fail 'Could not inspect effective Git config.'
    if command -p git config --name-only --get-regexp "$key" >/dev/null; then
        fail 'Found an effective Git transport or credential override.'
    fi
    printf 'PASS: no checked credential channels in the %s session\n' "$user"
}

setup_toolchain() {
    session_check
    bash scripts/toolchain.sh setup
    bash scripts/toolchain.sh doctor
    bash scripts/toolchain.sh check-locks
    local ansible=$PWD/infra/ansible
    ANSIBLE_CONFIG="$ansible/ansible.cfg" ANSIBLE_ROLES_PATH="$ansible/roles" \
        ANSIBLE_HOME="$PWD/.toolchain/ansible" \
        "$ansible/.venv/bin/ansible-playbook" -i "$ansible/inventories/lab.yml" \
        --limit linux-lab --extra-vars '{"ansible_connection":"local"}' \
        "$ansible/playbooks/base.yml"
}

main() {
    local mode=${1:-} user
    case "$mode" in
        -h|--help) usage; return ;;
        check-package|prepare) [[ $# == 4 ]] || fail 'Use --help for arguments.' ;;
        verify|session-check|toolchain) [[ $# == 1 ]] || fail 'Use --help for arguments.' ;;
        *) usage >&2; exit 2 ;;
    esac
    if [[ $mode == session-check || $mode == toolchain ]]; then
        require_vm
        if [[ $mode == session-check ]]; then session_check; else setup_toolchain; fi
        return
    fi
    export PATH=/usr/sbin:/usr/bin:/sbin:/bin LC_ALL=C
    if [[ $mode != check-package ]]; then
        require_vm
        ((EUID == 0)) || fail 'Use a local VM administrator for prepare or verify.'
    fi
    if [[ $mode == verify ]]; then verify_roles; return; fi
    check_inputs "$2" "$3" "$4"
    check_hash "$2" "$3"
    bundle_stage=$(mktemp -d /tmp/pour-soi-t03.XXXXXXXX)
    trap 'rm -rf -- "$bundle_stage"' EXIT
    cp -- "$2" "$bundle_stage/candidate.bundle"
    check_hash "$bundle_stage/candidate.bundle" "$3"
    if [[ $mode == prepare ]]; then
        [[ ! -L $lab_home && $(stat -c '%u:%a' "$lab_home") =~ ^0:(711|755)$ ]] ||
            fail 'Expected an administrator-owned /home directory.'
        [[ ! -L /run/pour-soi-t03 ]] || fail 'Unexpected preparation lock directory.'
        install -d -m 700 /run/pour-soi-t03
        exec 9</run/pour-soi-t03
        flock -n 9 || fail 'Another VM preparation is running.'
        ensure_packages
    fi
    check_bundle "$bundle_stage/candidate.bundle" "$3" "$4" "$bundle_stage"
    [[ $mode == prepare ]] || return 0
    chmod 0711 "$bundle_stage"
    chmod 0444 "$bundle_stage/candidate.bundle"
    mkdir "$bundle_stage/empty-skel"
    for user in "${roles[@]}"; do
        ensure_account "$user" "$bundle_stage/empty-skel"
        ensure_clone "$user" "$bundle_stage/candidate.bundle" "$4"
    done
    verify_roles
}

if [[ ${BASH_SOURCE[0]} == "$0" ]]; then
    main "$@"
fi
