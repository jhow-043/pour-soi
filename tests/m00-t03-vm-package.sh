#!/usr/bin/env bash
set -euo pipefail
umask 077

root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)
script=$root/scripts/m00-t03-prepare-vm.sh
scratch=$(mktemp -d)
trap 'rm -rf -- "$scratch"' EXIT

reject() {
    local message=$1
    shift
    if "$@" >"$scratch/negative.log" 2>&1; then
        printf 'FAIL: accepted invalid package or invocation\n' >&2
        exit 1
    fi
    grep -Fq -- "$message" "$scratch/negative.log" || {
        cat "$scratch/negative.log" >&2
        exit 1
    }
}

export GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null
repo=$scratch/source
git init -q --template= --initial-branch=chore/m00-t03 "$repo"
git -C "$repo" -c user.name=Fixture -c user.email=fixture@example.invalid \
    commit -qm 'Fixture base' --allow-empty
base=$(git -C "$repo" rev-parse HEAD)
git -C "$repo" -c user.name=Fixture -c user.email=fixture@example.invalid \
    commit -qm 'Fixture candidate' --allow-empty
candidate=$(git -C "$repo" rev-parse HEAD)
git -C "$repo" branch unrelated "$base"
git -C "$repo" bundle create "$scratch/full.bundle" refs/heads/chore/m00-t03
git -C "$repo" bundle create "$scratch/multiple.bundle" --branches
git -C "$repo" bundle create "$scratch/incremental.bundle" "$base..refs/heads/chore/m00-t03"
digest() {
    local checksum
    checksum=$(sha256sum <"$1")
    printf '%s\n' "${checksum%% *}"
}

bash "$script" check-package "$scratch/full.bundle" "$(digest "$scratch/full.bundle")" "$candidate"
printf 'PASS: full bundle with expected ref and SHA imports into an empty repository\n'
reject 'Bundle SHA-256 mismatch' bash "$script" check-package "$scratch/full.bundle" \
    "$(digest "$scratch/multiple.bundle")" "$candidate"
reject 'exactly the expected SHA and ref' bash "$script" check-package "$scratch/full.bundle" \
    "$(digest "$scratch/full.bundle")" "$base"
reject 'exactly the expected SHA and ref' bash "$script" check-package "$scratch/multiple.bundle" \
    "$(digest "$scratch/multiple.bundle")" "$candidate"
reject 'lacks these prerequisite commits' bash "$script" check-package \
    "$scratch/incremental.bundle" "$(digest "$scratch/incremental.bundle")" "$candidate"
ln -s full.bundle "$scratch/linked.bundle"
reject 'Expected a regular bundle file' bash "$script" check-package "$scratch/linked.bundle" \
    "$(digest "$scratch/full.bundle")" "$candidate"
printf 'PASS: wrong checksum, wrong SHA, extra refs, incomplete history and symlinks rejected\n'
