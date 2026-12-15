#!/usr/bin/env bash
set -euo pipefail
umask 077

repo=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)
source "$repo/scripts/lib/toolchain.sh"

check_lockfiles_exist() {
    local path
    for path in apps/backend/uv.lock infra/ansible/uv.lock apps/frontend/pnpm-lock.yaml; do
        [[ -s $repo/$path ]] || fail "Missing lockfile: $path. Restore it from the approved commit."
    done
}

check_platform() {
    [[ $(uname -s)-$(uname -m) == Linux-x86_64 ]] ||
        fail 'This bootstrap provides pinned Linux x86_64 artifacts. See DEVELOPMENT.md.'
    local libc major minor tool
    libc=$(getconf GNU_LIBC_VERSION 2>/dev/null) || fail 'The pinned artifacts require glibc.'
    [[ $libc =~ ^glibc\ ([0-9]+)\.([0-9]+)$ ]] || fail "Unrecognized glibc version: $libc"
    major=${BASH_REMATCH[1]} minor=${BASH_REMATCH[2]}
    (( major > 2 || (major == 2 && minor >= 28) )) || fail "glibc 2.28 or newer is required: $libc"
    for tool in curl tar xz gzip sha256sum awk flock; do
        require_command "$tool"
    done
}

install_archive() (
    local dest=$1 filename=$2 url=$3 components=$4 work checksum
    [[ ! -e $dest ]] || exit 0
    checksum=$(awk -v name="$filename" '$2 == name { print $1 }' "$repo/scripts/toolchain.sha256")
    [[ $checksum =~ ^[a-f0-9]{64}$ ]] || fail "No unique SHA-256 pin for $filename."
    work=$(mktemp -d "$toolchain/download.XXXXXXXX")
    trap 'rm -rf -- "$work"' EXIT
    cd -- "$work"
    curl -q --fail --silent --show-error --location --proto '=https' --proto-redir '=https' \
        --connect-timeout 15 --max-time 180 --output "$filename" "$url"
    printf '%s  %s\n' "$checksum" "$filename" | sha256sum --check --status ||
        fail "SHA-256 mismatch for $filename."
    mkdir payload
    tar -xf "$filename" -C payload --strip-components="$components" --no-same-owner
    mv -T -- payload "$dest"
)

bootstrap() {
    local python_asset python_release node_asset uv_release pnpm_release
    python_asset="cpython-$python_version+$python_build"
    python_asset+="-x86_64-unknown-linux-gnu-install_only_stripped.tar.gz"
    python_release="https://github.com/astral-sh/python-build-standalone/releases/download"
    python_release+="/$python_build"
    install_archive "$python_dir" "$python_asset" "$python_release/$python_asset" 1
    uv_release="https://github.com/astral-sh/uv/releases/download/$uv_version"
    install_archive "$uv_dir" "uv-$uv_version-x86_64-unknown-linux-gnu.tar.gz" \
        "$uv_release/uv-x86_64-unknown-linux-gnu.tar.gz" 1
    node_asset="node-v$node_version-linux-x64.tar.xz"
    install_archive "$node_dir" "$node_asset" "https://nodejs.org/dist/v$node_version/$node_asset" 1
    pnpm_release="https://github.com/pnpm/pnpm/releases/download/v$pnpm_version"
    install_archive "$pnpm_dir" "pnpm-$pnpm_version-linux-x64.tar.gz" \
        "$pnpm_release/pnpm-linux-x64.tar.gz" 0
    check_bootstrap_tools
    check_python
}

check_python_locks() {
    local project
    for project in apps/backend infra/ansible; do
        "$uv" lock --project "$repo/$project" --python "$python" --check
    done
}

sync_locked() {
    check_python_locks
    run_pnpm install --frozen-lockfile --ignore-scripts
    local project
    for project in apps/backend infra/ansible; do
        "$uv" sync --project "$repo/$project" --python "$python" --locked
    done
}

update_locks() {
    local project
    for project in apps/backend infra/ansible; do
        "$uv" lock --project "$repo/$project" --python "$python"
    done
    run_pnpm install --lockfile-only --no-frozen-lockfile --ignore-scripts
}

report_versions() {
    require_tool 'backend Python' "$repo/apps/backend/.venv/bin/python"
    require_tool Ansible "$repo/infra/ansible/.venv/bin/ansible"
    require_tool TypeScript "$repo/apps/frontend/node_modules/.bin/tsc"
    local installed_python tsc_version tsc_pin ansible_report ansible_pin
    installed_python=$("$repo/apps/backend/.venv/bin/python" --version)
    require_version 'backend Python' "$installed_python" "Python $python_version"
    require_version 'Ansible Python' "$("$repo/infra/ansible/.venv/bin/python" --version)" \
        "Python $python_version"
    tsc_version=$(run_pnpm exec tsc --version)
    tsc_pin=$(jq -er '.devDependencies.typescript' "$repo/apps/frontend/package.json")
    require_version TypeScript "$tsc_version" "Version $tsc_pin"
    ansible_pin=$("$python" - "$repo/infra/ansible/pyproject.toml" <<'PY'
import sys
import tomllib

with open(sys.argv[1], "rb") as manifest:
    dependencies = tomllib.load(manifest)["project"]["dependencies"]
pin = next(item for item in dependencies if item.startswith("ansible-core=="))
print(pin.removeprefix("ansible-core=="))
PY
    )
    ansible_report=$(ANSIBLE_HOME="$toolchain/ansible" \
        ANSIBLE_CONFIG="$repo/infra/ansible/ansible.cfg" \
        "$repo/infra/ansible/.venv/bin/ansible" --version)
    require_version Ansible "${ansible_report%%$'\n'*}" "ansible [core $ansible_pin]"
    printf '%s\n' "$installed_python"
    "$node" --version
    "$uv" --version
    (cd -- "$repo" && "$pnpm" --version)
    printf '%s\n' "$tsc_version" "${ansible_report%%$'\n'*}"
}

case ${1:-} in
    setup|update-locks)
        if [[ $1 == setup ]]; then
            check_lockfiles_exist
        fi
        init_toolchain
        check_platform
        mkdir -p -- "$toolchain/tmp" "$toolchain/run"
        exec 9> "$toolchain/setup.lock"
        flock -n 9 || fail 'Another setup is running in this worktree.'
        bootstrap
        if [[ $1 == setup ]]; then
            sync_locked
            report_versions
        else
            update_locks
        fi
        ;;
    doctor|versions|check-locks)
        check_lockfiles_exist
        init_toolchain
        check_bootstrap_tools
        check_python
        case $1 in
            doctor)
                check_platform
                printf 'Linux %s\nuv: %s\nNode.js: %s\npnpm: %s\nPython: %s\n' \
                    "$(uname -m)" "$uv" "$node" "$pnpm" "$python"
                printf 'Ansible: %s\nTypeScript: %s\n' "$repo/infra/ansible/.venv/bin/ansible" \
                    "$repo/apps/frontend/node_modules/.bin/tsc"
                report_versions
                ;;
            versions) report_versions ;;
            check-locks)
                check_python_locks
                run_pnpm install --lockfile-only --frozen-lockfile --ignore-scripts
                ;;
        esac
        ;;
    *) fail 'Usage: bash scripts/toolchain.sh {setup|doctor|versions|check-locks|update-locks}' ;;
esac
