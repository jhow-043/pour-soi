#!/usr/bin/env bash

fail() {
    printf 'Error: %s\n' "$*" >&2
    exit 1
}

require_command() {
    command -v "$1" >/dev/null ||
        fail "Missing Linux prerequisite: $1. See docs/engineering/DEVELOPMENT.md."
}

init_toolchain() {
    require_command jq
    python_version=$(< "$repo/.python-version")
    node_version=$(< "$repo/.node-version")
    uv_version=$(< "$repo/.uv-version")
    pnpm_version=$(jq -er '.packageManager | capture("^pnpm@(?<version>[0-9.]+)$").version' \
        "$repo/apps/frontend/package.json") || fail 'Invalid packageManager pin in package.json.'
    local pin
    for pin in "$python_version" "$node_version" "$uv_version" "$pnpm_version"; do
        [[ $pin =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || fail "Expected a stable exact version: $pin"
    done

    toolchain="$repo/.toolchain"
    python_build=20261211
    python_dir="$toolchain/python-$python_version+$python_build"
    uv_dir="$toolchain/uv-$uv_version"
    node_dir="$toolchain/node-$node_version"
    pnpm_dir="$toolchain/pnpm-$pnpm_version"
    uv="$uv_dir/uv"
    python="$python_dir/bin/python3"
    node="$node_dir/bin/node"
    pnpm="$pnpm_dir/pnpm"

    unset VIRTUAL_ENV UV_PROJECT_ENVIRONMENT UV_INDEX UV_INDEX_URL UV_EXTRA_INDEX_URL
    export PATH="$node_dir/bin:$PATH"
    export XDG_CACHE_HOME="$toolchain/cache" XDG_CONFIG_HOME="$toolchain/config"
    export XDG_DATA_HOME="$toolchain/data" XDG_STATE_HOME="$toolchain/state"
    export UV_CACHE_DIR="$toolchain/cache/uv" UV_NO_CONFIG=1
    export UV_PYTHON_DOWNLOADS=never UV_DEFAULT_INDEX=https://pypi.org/simple
    export PNPM_HOME="$toolchain/pnpm-home" npm_config_registry=https://registry.npmjs.org/
    export npm_config_userconfig=/dev/null npm_config_globalconfig=/dev/null
}

require_tool() {
    [[ -x $2 ]] || fail "$1 is missing at $2. Run bash scripts/toolchain.sh setup."
}

require_version() {
    local tool=$1 actual=$2 expected=$3
    [[ $actual == "$expected" ]] || fail "$tool version mismatch: expected $expected, got $actual."
}

check_bootstrap_tools() {
    require_tool uv "$uv"
    require_tool Node.js "$node"
    require_tool pnpm "$pnpm"
    local version actual
    version=$("$uv" --version)
    read -r _ actual _ <<< "$version"
    require_version uv "$actual" "$uv_version"
    require_version Node.js "$("$node" --version)" "v$node_version"
    require_version pnpm "$(cd -- "$repo" && "$pnpm" --version)" "$pnpm_version"
}

check_python() {
    require_tool Python "$python"
    require_version Python "$("$python" --version)" "Python $python_version"
}

run_pnpm() {
    TMPDIR="$toolchain/tmp" XDG_RUNTIME_DIR="$toolchain/run" \
        "$pnpm" --dir "$repo/apps/frontend" --store-dir "$toolchain/pnpm-store" "$@"
}
