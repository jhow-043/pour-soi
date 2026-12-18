#!/usr/bin/env bash
set -euo pipefail
umask 077

root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)
source "$root/scripts/m00-t03-prepare-vm.sh"

scratch=$(mktemp -d)
trap 'rm -rf -- "$scratch"' EXIT
lab_home=$scratch/home
mkdir "$lab_home" "$scratch/accounts" "$scratch/skel"
user=poursoi-impl
denial="User $user is not allowed to run sudo on fixture.example."
grant="User $user may run the following commands on fixture.example:"

write_account() {
    printf '%s:x:1001:1001:%s:%s/%s:/bin/bash\n' "$1" "$account_label" "$lab_home" "$1" \
        >"$scratch/accounts/$1"
}
getent() {
    case "$1" in
        -s) [[ $2 == files && $3 == passwd && -f $scratch/accounts/$4 ]] &&
                cat "$scratch/accounts/$4" ;;
        passwd) [[ -f $scratch/accounts/$2 ]] && cat "$scratch/accounts/$2" ;;
        group) [[ -f $scratch/accounts/$2 ]] ;;
        *) return 99 ;;
    esac
}
id() {
    if [[ $1 == -Gn ]]; then printf '%s\n' "$2"; else command id "$1"; fi
}
passwd() { printf '%s L 2026-12-18 0 99999 7 -1\n' "$user"; }
sudo() {
    [[ $* == "-n -l -U $user" && $LC_ALL == C ]] || return 99
    printf '%s\n' "${policy_output-User $user is not allowed to run sudo on fixture.example.}" \
        >&"${policy_fd:-1}"
    return "${policy_status:-0}"
}
useradd() {
    local new_user=${!#}
    [[ ! -e $scratch/accounts/$new_user ]] || return 99
    write_account "$new_user"
    mkdir -m 700 "$lab_home/$new_user"
    printf '%s\n' "$new_user" >>"$scratch/created"
}
as_role() {
    # Account database and identity changes are simulated. Files and Git are real.
    shift
    "$@"
}
install() {
    if [[ $# == 9 && $1 == -d && $3 == 700 && $4 == -o && $6 == -g &&
        $5 == "$7" && $9 == "$lab_home/$5" ]]; then
        command install -d -m 700 -- "$9"
    else
        command install "$@"
    fi
}

expect_denial() (
    policy_output=$1 policy_status=$2 policy_fd=$3
    check_account "$user"
)

expect_rejection() {
    local message=$1 policy_output=$2 policy_status=$3 policy_fd=1
    if (check_account "$user") >"$scratch/rejection.log" 2>&1; then
        printf 'FAIL: an unsafe sudo policy was accepted\n' >&2
        exit 1
    fi
    grep -Fq -- "$message" "$scratch/rejection.log" || {
        cat "$scratch/rejection.log" >&2
        exit 1
    }
}

write_account "$user"
mkdir -m 700 "$lab_home/$user"
expect_denial "$denial" 0 1
expect_denial "$denial" 1 2
expect_rejection 'A sudo rule applies' "$grant"$'\n    (ALL : ALL) ALL' 0
expect_rejection 'A sudo rule applies' "$denial"$'\n'"$grant"$'\n    (root) /usr/bin/id' 0
expect_rejection 'Could not verify sudo denial' '' 0
expect_rejection 'Could not verify sudo denial' 'sudo: a password is required' 1
expect_rejection 'Could not verify sudo denial' "sudo: policy lookup failed"$'\n'"$denial" 1
expect_rejection 'Could not verify sudo denial' "$denial" 2
expect_rejection 'Could not verify sudo denial' \
    'User poursoi-review is not allowed to run sudo on fixture.example.' 0
printf 'PASS: explicit sudo denial at exit 0 or 1, grants and ambiguous responses rejected\n'

export GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null
repo=$scratch/repo
git init -q --template= --initial-branch="$branch" "$repo"
git -C "$repo" config user.name Fixture
git -C "$repo" config user.email fixture@example.invalid
printf 'base\n' >"$repo/notes"
git -C "$repo" add notes
git -C "$repo" commit -qm 'Fixture base'
base=$(git -C "$repo" rev-parse HEAD)
git -C "$repo" bundle create "$scratch/old.bundle" "$ref"

# Resume from the first account already present after the sudo check failed.
ensure_account "$user" "$scratch/skel"
[[ ! -e $scratch/created && -d $lab_home/$user/work ]]
ensure_clone "$user" "$scratch/old.bundle" "$base"
clone=$lab_home/$user/work/pour-soi
git -C "$clone" switch -qc local-work
git -C "$clone" -c user.name=Fixture -c user.email=fixture@example.invalid \
    commit -qm 'Local work' --allow-empty
head_before=$(git -C "$clone" rev-parse HEAD)
inode_before=$(stat -c %i -- "$clone/.git")
printf 'local edit\n' >"$clone/notes"
printf 'untracked\n' >"$clone/local.txt"
status_before=$(git -C "$clone" status --porcelain)

git -C "$repo" commit -qm 'Fixture update' --allow-empty
candidate=$(git -C "$repo" rev-parse HEAD)
git -C "$repo" bundle create "$scratch/new.bundle" "$ref"
for attempt in 1 2; do
    for role in "${roles[@]}"; do
        ensure_account "$role" "$scratch/skel"
        ensure_clone "$role" "$scratch/new.bundle" "$candidate"
    done
done
[[ $(cat "$scratch/created") == poursoi-review ]]
[[ $(git -C "$clone" rev-parse HEAD) == "$head_before" ]]
[[ $(git -C "$clone" symbolic-ref --short HEAD) == local-work ]]
[[ $(stat -c %i -- "$clone/.git") == "$inode_before" ]]
[[ $(git -C "$clone" status --porcelain) == "$status_before" ]]
[[ $(cat "$clone/notes") == 'local edit' && $(cat "$clone/local.txt") == untracked ]]
[[ $(git -C "$clone" rev-parse "refs/pour-soi/candidates/$candidate") == "$candidate" ]]
[[ $(git -C "$lab_home/poursoi-review/work/pour-soi" rev-parse HEAD) == "$candidate" ]]
printf 'PASS: partial provisioning resumes and a new bundle preserves existing local work\n'

write_account poursoi-resume
ensure_account poursoi-resume "$scratch/skel"
[[ -d $lab_home/poursoi-resume/work && $(cat "$scratch/created") == poursoi-review ]]
printf 'PASS: a valid partial account can recover its missing home and workspace\n'
