#!/usr/bin/env bash
set -euo pipefail
umask 077

repo=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)
source "$repo/scripts/lib/toolchain.sh"

usage() {
    fail 'Usage: bash scripts/ansible-base.sh check [linux-lab] | apply linux-lab VM_IP VM_USER'
}

mode=${1:-}
[[ $mode == check || $mode == apply ]] || usage
lab_target=linux-lab
target=${2:-$lab_target}
[[ $target == "$lab_target" ]] || fail "Unexpected lab target: $target (expected $lab_target)."
if [[ $mode == apply ]]; then
    [[ $# == 4 ]] || usage
else
    [[ $# -le 2 ]] || usage
fi

require_command jq
ansible_root="$repo/infra/ansible"
ansible_bin="$ansible_root/.venv/bin"
inventory="$ansible_root/inventories/lab.yml"
playbook="$ansible_root/playbooks/base.yml"
require_tool ansible-playbook "$ansible_bin/ansible-playbook"
require_tool ansible-inventory "$ansible_bin/ansible-inventory"
export ANSIBLE_CONFIG="$ansible_root/ansible.cfg" ANSIBLE_ROLES_PATH="$ansible_root/roles"
export ANSIBLE_HOME="$repo/.toolchain/ansible" ANSIBLE_LOCAL_TEMP="$repo/.toolchain/ansible/tmp"
inventory_json=$("$ansible_bin/ansible-inventory" --inventory "$inventory" --list)
jq -e --arg target "$target" \
    '.lab.hosts == [$target] and (._meta.hostvars | keys) == [$target]' \
    <<< "$inventory_json" > /dev/null || fail 'The lab inventory must contain exactly linux-lab.'

play=("$ansible_bin/ansible-playbook" --inventory "$inventory" --limit "$target")
"${play[@]}" --syntax-check "$playbook"
"${play[@]}" --list-hosts "$playbook"
[[ $mode == apply ]] || exit 0

address=$("$ansible_bin/python" - "$3" <<'PY'
import ipaddress
import sys

try:
    address = ipaddress.ip_address(sys.argv[1])
    if (
        address.is_multicast or address.is_unspecified or address.is_loopback or "%" in sys.argv[1]
    ):
        raise ValueError
except ValueError:
    sys.exit("Error: expected a unicast IP address for the disposable VM.")
print(address)
PY
)
[[ $4 =~ ^[a-z_][a-z0-9_-]*$ && $4 != root ]] || fail 'Expected an unprivileged VM username.'
require_command ssh
vars=$(jq -cn --arg host "$address" --arg user "$4" '{ansible_host:$host, ansible_user:$user}')
"${play[@]}" --extra-vars "$vars" "$playbook"
