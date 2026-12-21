#!/usr/bin/env bash
set -euo pipefail

usage() {
    printf 'Usage: bash %s {role|owner} EXPECTED_SHA\n' "$0"
}
fail() { printf '%s\n' "$*" >&2; exit 1; }

check_role() {
    local role
    role=$(id -un)
    case "$role" in
        poursoi-impl|poursoi-review) ;;
        *) fail 'Run from the actual IDE/ECC session of a lab role.' ;;
    esac
    printf 'role=%s\n' "$role"
    bash "$root/scripts/m00-t03-prepare-vm.sh" session-check
    bash "$root/scripts/m00-t03-audit-wsl.sh"
    awk '
        {
            for (i = 7; i < NF; i++) {
                if ($i != "-") continue
                if ($(i+1) ~ /^(vboxsf|virtiofs|9p|drvfs|cifs|smb3|nfs|nfs4|fuse\.vmhgfs-fuse)$/)
                    shared++
                break
            }
        }
        END { print "mounts.shared_candidates=" shared+0 }
    ' /proc/self/mountinfo
    echo 'manual=hypervisor, IDE/ECC channels and host canaries'
}

check_owner_ssh() {
    local reply ssh_status=0
    reply=$(ssh -T -o BatchMode=yes -o StrictHostKeyChecking=yes \
        -o ConnectTimeout=8 git@github.com 2>&1) || ssh_status=$?
    printf 'owner.ssh_exit=%s\n' "$ssh_status"
    if [[ $ssh_status == 1 && $reply == *'Hi jhow-043! You'\''ve successfully authenticated'* ]]; then
        echo 'owner.ssh=verified'
    else
        echo 'owner.ssh=pending'
        return 1
    fi
}

check_owner_project() {
    GH_PROMPT_DISABLED=1 gh api --hostname github.com graphql -f 'query=query {
        user(login: "jhow-043") {
            projectV2(number: 3) {
                number title public closed
                repositories(first: 20) { nodes { nameWithOwner } }
                fields(first: 50) {
                    nodes {
                        ... on ProjectV2FieldCommon { name dataType }
                        ... on ProjectV2SingleSelectField { options { name } }
                    }
                }
                views(first: 20) {
                    nodes {
                        name layout filter
                        groupByFields(first: 5) { nodes { ... on ProjectV2FieldCommon { name } } }
                        verticalGroupByFields(first: 5) {
                            nodes { ... on ProjectV2FieldCommon { name } }
                        }
                    }
                }
                items(first: 100) {
                    totalCount
                    nodes {
                        content { ... on Issue { number repository { nameWithOwner } } }
                        status: fieldValueByName(name: "Status") {
                            ... on ProjectV2ItemFieldSingleSelectValue { name }
                        }
                    }
                }
            }
        }
    }' | jq -e '
        .data.user.projectV2 | select(.number == 3 and .public == false and .closed == false)
        | select(any(.repositories.nodes[]; .nameWithOwner == "jhow-043/pour-soi"))
        | {
            number, total: .items.totalCount,
            fields: [.fields.nodes[] | select(.name |
                IN("ID", "Status", "Prioridade", "Complexidade", "Risco", "Especialização"))],
            views: [.views.nodes[] | select(.name | IN("Quadro M00", "Roadmap"))],
            counts: [.items.nodes[] | .status.name // "unset"] | group_by(.) |
                map({status: .[0], count: length}),
            tracked: [.items.nodes[] | select(.content.repository.nameWithOwner ==
                "jhow-043/pour-soi" and (.content.number | IN(53, 54, 55, 56))) |
                {issue: .content.number, status: .status.name}]
        }
    '
}

check_owner() {
    local login ssh_pending=0
    grep -qi microsoft /proc/sys/kernel/osrelease || fail 'Use the owner WSL session.'
    login=$(GH_PROMPT_DISABLED=1 gh api --hostname github.com user --jq .login)
    [[ $login == jhow-043 ]] || fail 'Unexpected authenticated account.'
    echo 'owner.account=jhow-043'
    check_owner_ssh || ssh_pending=1
    check_owner_project
    echo 'manual=authenticated issue and pull request forms'
    return "$ssh_pending"
}

if [[ ${1:-} == --help ]]; then usage; exit 0; fi
if [[ $# != 2 || ! $2 =~ ^[0-9a-f]{40}$ ]]; then usage >&2; exit 2; fi
case "$1" in role|owner) ;; *) usage >&2; exit 2 ;; esac
root=$(cd -- "$(dirname -- "$0")/.." && pwd)
[[ $(git -C "$root" rev-parse HEAD) == "$2" ]] || fail 'Checkout does not match the candidate.'
cd -- "$root"
printf 'candidate=%s\n' "$2"
date --iso-8601=seconds
if [[ $1 == role ]]; then check_role; else check_owner; fi
