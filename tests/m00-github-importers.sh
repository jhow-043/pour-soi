#!/usr/bin/env bash
set -euo pipefail

case "${1:-all}" in
  issues|project|all) suite=${1:-all} ;;
  *) printf 'Usage: bash %s [issues|project|all]\n' "$0" >&2; exit 2 ;;
esac

root=$(cd -- "$(dirname -- "$0")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
mkdir "$tmp/bin"
install -m 700 "$root/tests/fixtures/m00-github/gh" "$tmp/bin/gh"
ln -s /bin/true "$tmp/bin/sleep"
ln -s /bin/false "$tmp/bin/curl"
export PATH="$tmp/bin:$PATH"
unset GH_TOKEN GITHUB_TOKEN GH_ENTERPRISE_TOKEN GITHUB_ENTERPRISE_TOKEN
export M00_GITHUB_FIXTURE_STATE="$tmp/state.json"
issues="$root/scripts/m00-github-issues.sh"
project="$root/scripts/m00-github-project.sh"

fail() { printf 'FAIL: %s\n' "$*" >&2; exit 1; }

test_issue_idempotence() {
  jq -e '
    (.milestones|length) == 9 and (.issues|length) == 75 and (.labels|length) == 4
    and (.parents|length) == 51 and ([.dependencies[][]]|length) == 63
    and ([.issues[] | select(.state == "closed" and .state_reason == "completed")
          | .title | split("]")[0][1:]] | sort) == ["M00-T01", "M00-T02", "M00-T04"]
    and any(.issues[]; (.title | startswith("[M00-T03] ")) and .state == "open")
  ' "$M00_GITHUB_FIXTURE_STATE" >/dev/null || fail 'Issue fixture inventory'
  jq -e '
    any(.issues[]; (.title | startswith("[M00-T04] "))
      and (.body | contains("/specs/m00-t04.md#registro-de-homologação")
                   and contains("/pull/81")))
  ' "$M00_GITHUB_FIXTURE_STATE" >/dev/null || fail 'T04 issue lacks qualification or integration'
  cp "$M00_GITHUB_FIXTURE_STATE" "$tmp/issues-before.json"
  bash "$issues" preview >"$tmp/issues-preview" 2>"$tmp/issues.err"
  bash "$issues" apply >"$tmp/issues-reapply" 2>"$tmp/issues.err"
  [[ ! -s $tmp/issues-preview && ! -s $tmp/issues-reapply ]] \
    || fail 'Issue importer proposed writes'
  cmp -s "$M00_GITHUB_FIXTURE_STATE" "$tmp/issues-before.json" || fail 'Issue importer wrote twice'
  printf 'PASS: Issue importer idempotence\n'
}

test_issue_drift() {
  local target=$1 mode=$2
  local blocked blocker
  blocked=$(jq -er --arg prefix "[$target] " \
    '.issues[] | select(.title|startswith($prefix)) | .number' "$tmp/issues-before.json")
  blocker=$(jq -er '.issues[] | select(.title|startswith("[M00-T04] ")) | .number' \
    "$tmp/issues-before.json")
  jq --arg number "$blocked" --argjson blocker "$blocker" '
    .dependencies[$number] += [$blocker] | .labels |= map(select(.name != "technical-debt"))
  ' "$tmp/issues-before.json" >"$tmp/drift.json"
  cp "$tmp/drift.json" "$M00_GITHUB_FIXTURE_STATE"
  if bash "$issues" "$mode" >"$tmp/drift.out" 2>"$tmp/drift.err"; then
    fail "$mode accepted an unexpected blocker on $target"
  fi
  grep -F "Dependência fora do DAG em $target." "$tmp/drift.err" >/dev/null \
    || fail "$mode failed for the wrong reason on $target"
  [[ ! -s $tmp/drift.out ]] || fail "$mode emitted an executable plan despite drift"
  cmp -s "$M00_GITHUB_FIXTURE_STATE" "$tmp/drift.json" || fail "$mode wrote before validation"
}

test_project_idempotence() {
  bash "$project" 1 apply >"$tmp/project-first"
  jq -e '
    def ids_at_status($status):
      [.items[].fieldValues.nodes
       | select(any(.[]; .field.name == "Status" and .optionId == $status))
       | .[] | select(.field.name == "ID") | .value] | sort;
    (.items|length) == 75
    and ids_at_status("Done") == ["M00-T01", "M00-T02", "M00-T04"]
    and ids_at_status("In Progress") == ["M00-T03"]
  ' "$M00_GITHUB_FIXTURE_STATE" >/dev/null || fail 'Initial Project statuses'
  cp "$M00_GITHUB_FIXTURE_STATE" "$tmp/project-before.json"
  bash "$project" 1 preview | jq -e 'length == 0' >/dev/null || fail 'Project preview changed'
  bash "$project" 1 apply | jq -e 'length == 0' >/dev/null || fail 'Project reapply changed'
  cmp -s "$M00_GITHUB_FIXTURE_STATE" "$tmp/project-before.json" || fail 'Project wrote twice'
  printf 'PASS: Project importer idempotence\n'
}

test_project_status_preservation() {
  jq '
    def issue_node($id): .issues[] | select(.title | startswith("[\($id)] ")) | .node_id;
    def set_status($status):
      .fieldValues.nodes |= map(if .field.name == "Status" then .optionId = $status else . end);
    issue_node("M00-T03") as $t03 | issue_node("M00-T02") as $t02
    | issue_node("M00-T04") as $t04 | issue_node("M00-T05") as $t05
    | .items |= map(
        if .content.id == $t03 then set_status("Backlog")
        elif .content.id == $t02 then set_status("Review")
        elif .content.id == $t04 then set_status("Blocked")
        elif .content.id == $t05 then
          .fieldValues.nodes |= map(select(.field.name != "Status"))
        else . end
      )
  ' "$tmp/project-before.json" >"$M00_GITHUB_FIXTURE_STATE"
  cp "$M00_GITHUB_FIXTURE_STATE" "$tmp/project-returned.json"

  bash "$project" 1 preview >"$tmp/project-returned-plan.json"
  jq -e '. == [{adicionar:false, campos:["Status"], id:"M00-T05"}]' \
    "$tmp/project-returned-plan.json" >/dev/null || {
      cat "$tmp/project-returned-plan.json" >&2
      fail 'Project proposed changing an assigned status'
    }
  bash "$project" 1 apply >"$tmp/project-returned-apply.json"
  jq -e --slurpfile old "$tmp/project-returned.json" '
    ($old[0].issues[] | select(.title | startswith("[M00-T05] ")).node_id) as $missing
    | .writes == ($old[0].writes + 1)
    and ([.items[] | select(.content.id != $missing)] ==
         [$old[0].items[] | select(.content.id != $missing)])
    and ([.items[] | select(.content.id == $missing).fieldValues.nodes[]
         | select(.field.name == "Status").optionId] == ["Backlog"])
  ' "$M00_GITHUB_FIXTURE_STATE" >/dev/null || fail 'Project changed assigned status on apply'
  bash "$project" 1 preview | jq -e 'length == 0' >/dev/null || fail 'Resume was not idempotent'
  printf 'PASS: assigned statuses preserved and unset status initialized\n'
}

bash "$issues" apply >"$tmp/issues-first" 2>"$tmp/issues.err" || {
  cat "$tmp/issues.err" >&2
  fail 'Could not initialize local Issues fixture'
}
if [[ $suite != project ]]; then
  test_issue_idempotence
  for target in EP-00.1 F00.1 M00-T02; do
    for mode in preview apply; do
      test_issue_drift "$target" "$mode"
    done
  done
  cp "$tmp/issues-before.json" "$M00_GITHUB_FIXTURE_STATE"
  printf 'PASS: extra blockers in epics, features and tasks stop preview and apply before writes\n'
fi
if [[ $suite != issues ]]; then
  test_project_idempotence
  test_project_status_preservation
fi
