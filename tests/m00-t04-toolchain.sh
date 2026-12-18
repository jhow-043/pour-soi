#!/usr/bin/env bash
set -euo pipefail

repo=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)
scratch=$(mktemp -d)
trap 'rm -rf -- "$scratch"' EXIT

fail() {
    printf 'FAIL: %s\n' "$*" >&2
    exit 1
}

expect_failure() {
    local expected=$1
    shift
    if "$@" > "$scratch/failure.log" 2>&1; then
        fail "unexpected success: $*"
    fi
    if ! grep -Eqi -- "$expected" "$scratch/failure.log"; then
        cat -- "$scratch/failure.log" >&2
        fail "missing error matching: $expected"
    fi
}

run_in() (
    cd -- "$1"
    shift
    "$@"
)

check_missing_lock() {
    local clone=$1 path=$2 action
    mv -- "$clone/$path" "$scratch/saved-lock"
    for action in setup check-locks; do
        expect_failure "Missing lockfile: $path" run_in "$clone" bash scripts/toolchain.sh "$action"
        [[ ! -e $clone/$path ]] || fail "$action recreated $path"
    done
    mv -- "$scratch/saved-lock" "$clone/$path"
}

check_preflight() {
    local clone=$1 path
    expect_failure 'uv is missing' run_in "$clone" bash scripts/toolchain.sh doctor
    for path in apps/backend/uv.lock infra/ansible/uv.lock apps/frontend/pnpm-lock.yaml; do
        check_missing_lock "$clone" "$path"
    done
    expect_failure 'Unexpected lab target' run_in "$clone" bash scripts/ansible-base.sh check all
    expect_failure 'Unexpected lab target' run_in "$clone" bash scripts/ansible-base.sh apply all
    [[ ! -e $clone/.toolchain ]] || fail 'preflight created a toolchain directory'
    printf 'PASS: missing tool, three missing locks and out-of-inventory targets\n'
}

lock_hashes() (
    cd -- "$1"
    sha256sum -- apps/backend/uv.lock infra/ansible/uv.lock apps/frontend/pnpm-lock.yaml
)

check_drift() (
    local clone=$1 manifest=$2 old=$3 new=$4 error=$5 action
    cd -- "$clone"
    sed "s|$old|$new|" "$manifest" > "$scratch/changed-manifest"
    cmp -s -- "$manifest" "$scratch/changed-manifest" && fail "fixture did not edit $manifest"
    cp -- "$manifest" "$scratch/saved-manifest"
    mv -- "$scratch/changed-manifest" "$manifest"
    for action in check-locks setup; do
        expect_failure "$error" bash scripts/toolchain.sh "$action"
        [[ $(lock_hashes "$clone") == "$baseline" ]] || fail "$action changed a lock for $manifest"
    done
    mv -- "$scratch/saved-manifest" "$manifest"
)

verify_clone() (
    local clone=$1
    cd -- "$clone"
    bash scripts/toolchain.sh setup
    bash scripts/toolchain.sh doctor
    bash scripts/toolchain.sh versions
    bash scripts/ansible-base.sh check
    [[ $(lock_hashes "$clone") == "$baseline" ]] || fail "lock drift: $clone"
    [[ -z $(git status --porcelain) ]] || fail "worktree became dirty: $clone"
)

case ${1:-} in
    --preflight|--full) mode=$1 ;;
    *) fail 'usage: bash tests/m00-t04-toolchain.sh {--preflight|--full}' ;;
esac
first="$scratch/clone one"
second="$scratch/clone two"
git clone --quiet --no-local --single-branch "$repo" "$first"
check_preflight "$first"
[[ $mode == --full ]] || exit 0

git clone --quiet --no-local --single-branch "$repo" "$second"
baseline=$(lock_hashes "$first")
verify_clone "$first"
verify_clone "$first"
verify_clone "$second"
run_in "$first" bash scripts/toolchain.sh versions > "$scratch/first-versions"
run_in "$second" bash scripts/toolchain.sh versions > "$scratch/second-versions"
diff -u -- "$scratch/first-versions" "$scratch/second-versions"
printf 'PASS: two clean clones, repeat installation and identical versions and lock hashes\n'

node_bin="$first/.toolchain/node-$(< "$first/.node-version")/bin/node"
mv -- "$node_bin" "$scratch/real-node"
printf '%s\n' '#!/usr/bin/env bash' 'printf "v24.0.0\n"' > "$node_bin"
chmod +x -- "$node_bin"
expect_failure 'Node.js version mismatch' run_in "$first" bash scripts/toolchain.sh doctor
mv -- "$scratch/real-node" "$node_bin"

tsc_bin="$first/apps/frontend/node_modules/.bin/tsc"
mv -- "$tsc_bin" "$scratch/local-tsc"
expect_failure 'TypeScript is missing' run_in "$first" bash scripts/toolchain.sh doctor
mv -- "$scratch/local-tsc" "$tsc_bin"

inventory="$first/infra/ansible/inventories/lab.yml"
cp -- "$inventory" "$scratch/lab.yml"
printf '%s\n' '        unexpected-lab:' '          ansible_host: 192.0.2.2' >> "$inventory"
expect_failure 'inventory must contain exactly linux-lab' \
    run_in "$first" bash scripts/ansible-base.sh check
mv -- "$scratch/lab.yml" "$inventory"
expect_failure 'unicast IP address' \
    run_in "$first" bash scripts/ansible-base.sh apply linux-lab 127.0.0.1 lab
expect_failure 'unprivileged VM username' \
    run_in "$first" bash scripts/ansible-base.sh apply linux-lab 192.0.2.1 root

check_drift "$first" apps/backend/pyproject.toml 'dependencies = \[\]' \
    'dependencies = ["idna==3.10"]' 'lockfile.*(outdated|updated)|needs to be updated'
check_drift "$first" infra/ansible/pyproject.toml 'ansible-core==[0-9.]*' \
    'ansible-core==2.22.0' 'lockfile.*(outdated|updated)|needs to be updated'
check_drift "$first" apps/frontend/package.json '"typescript": "[0-9.]*"' \
    '"typescript": "6.0.2"' 'frozen.lockfile|lockfile.*(outdated|not up to date)'
run_in "$first" bash scripts/toolchain.sh check-locks
[[ -z $(git -C "$first" status --porcelain) ]] || fail 'recovery left the worktree dirty'
printf 'PASS: runtime mismatch, invalid inventory and target, three stale locks and recovery\n'
