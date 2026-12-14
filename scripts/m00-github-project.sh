#!/usr/bin/env bash
set -euo pipefail

project_number=${1:-}
mode=${2:-preview}
if [[ ! $project_number =~ ^[1-9][0-9]*$ || ! $mode =~ ^(preview|apply)$ ]]; then
  printf 'Uso: bash %s NUMERO_DO_PROJECT [preview|apply]\n' "$0" >&2
  exit 2
fi

root=$(cd -- "$(dirname -- "$0")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
manifest=$tmp/manifest.json
perl "$root/scripts/m00-github-manifest.pl" >"$manifest"
repo=$(jq -r .repository "$manifest")
owner=${repo%%/*}

graphql() {
  gh api --hostname github.com graphql "$@"
}

project_query='
query($owner: String!, $number: Int!, $endCursor: String) {
  user(login: $owner) {
    projectV2(number: $number) {
      id title public closed
      fields(first: 100) {
        nodes {
          ... on ProjectV2FieldCommon { id name dataType }
          ... on ProjectV2SingleSelectField { options { id name } }
        }
      }
      items(first: 100, after: $endCursor) {
        pageInfo { hasNextPage endCursor }
        nodes {
          id
          content { ... on Issue { id repository { nameWithOwner } } }
          fieldValues(first: 100) {
            nodes {
              ... on ProjectV2ItemFieldTextValue {
                value: text
                field { ... on ProjectV2FieldCommon { name } }
              }
              ... on ProjectV2ItemFieldSingleSelectValue {
                optionId
                field { ... on ProjectV2FieldCommon { name } }
              }
            }
          }
        }
      }
    }
  }
}'

graphql --paginate -f query="$project_query" -f owner="$owner" -F number="$project_number" \
  | jq -es '
    map(.data.user.projectV2) as $pages
    | $pages[0] | select(.title == "Pour-soi" and .public == false and .closed == false)
    | .items = [ $pages[].items.nodes[] ]
    | .fields = (.fields.nodes | map({key: .name, value: .}) | from_entries)
  ' >"$tmp/project.json" || {
    printf 'Confirme um Project privado, aberto e intitulado Pour-soi.\n' >&2
    exit 1
  }

gh api --hostname github.com --paginate --method GET \
  "repos/$repo/issues?state=all&per_page=100" \
  | jq -cs '
    add | map(select(has("pull_request") | not) | . as $issue
              | (.title | capture("^\\[(?<id>(?:M00-T|EP-|F)[^]]+)\\]"))
              | {id, issue: $issue})
    | group_by(.id)
    | map(if length == 1 then {key: .[0].id, value: .[0].issue}
          else error("ID duplicado: \(.[0].id)") end) | from_entries
  ' >"$tmp/issues.json"

jq -ce --slurpfile project "$tmp/project.json" --slurpfile issues "$tmp/issues.json" '
  def field($name; $value; $type):
    $project[0].fields[$name] as $field
    | if $field.dataType != $type then error("Campo ausente ou incompatível: \($name)")
      elif $type == "SINGLE_SELECT" then
        ([$field.options[] | select(.name == $value) | .id]
          | if length == 1 then .[0]
            else error("Opção ausente ou ambígua: \($name) / \($value)") end)
          as $option
        | {name: $name, field: $field.id, value: {singleSelectOptionId: $option}}
      else {name: $name, field: $field.id, value: {text: $value}} end;
  def match_item($issue):
    [ $project[0].items[] | select(.content.id == $issue.node_id) ]
    | if length <= 1 then .[0] else error("Item duplicado: \($issue.title)") end;
  .issues | map(. as $spec
    | ($issues[0][$spec.id] // error("Issue ainda ausente: \($spec.id)")) as $issue
    | match_item($issue) as $item
    | ($item.fieldValues.nodes // []
       | map(select(.field.name != null) | {key: .field.name, value: .}) | from_entries) as $current
    | [
        field("ID"; .id; "TEXT"),
        (if .status == "Done" or $current.Status == null
           or (.id == "M00-T03" and $current.Status.optionId ==
               field("Status"; "Backlog"; "SINGLE_SELECT").value.singleSelectOptionId)
         then field("Status"; .status; "SINGLE_SELECT") else empty end),
        (if .kind == "task" then
           field("Prioridade"; .priority; "SINGLE_SELECT"),
           field("Complexidade"; .complexity; "SINGLE_SELECT"),
           field("Risco"; .risk; "SINGLE_SELECT"),
           field("Especialização"; .specialization; "TEXT")
         else empty end)
      ]
    | map(. as $change
      | $current[$change.name] as $old
      | if $old == null then .
        elif (.value.text // .value.singleSelectOptionId) == ($old.value // $old.optionId)
        then empty
        elif .name == "Status" then .
        else error("Campo divergente em \($spec.id): \(.name)") end
      )
    | {id: $spec.id, issue: $issue.node_id, item: $item.id, fields: .}
    | select(.item == null or (.fields | length) > 0)
  )
' "$manifest" >"$tmp/changes.json"

jq 'map({id, adicionar: (.item == null), campos: [.fields[].name]})' "$tmp/changes.json"
[[ $mode == apply ]] || exit 0

project=$(jq -r .id "$tmp/project.json")
add_item='
mutation($project: ID!, $issue: ID!) {
  addProjectV2ItemById(input: {projectId: $project, contentId: $issue}) { item { id } }
}'
update_fields='
mutation($project: ID!, $item: ID!, $field: ID!, $value: ProjectV2FieldValue!) {
  updateProjectV2ItemFieldValue(input: {
    projectId: $project, itemId: $item, fieldId: $field, value: $value
  }) { projectV2Item { id } }
}'

while IFS= read -r change; do
  item=$(jq -r .item <<<"$change")
  if [[ $item == null ]]; then
    issue=$(jq -r .issue <<<"$change")
    item=$(graphql -f query="$add_item" -f project="$project" -f issue="$issue" \
      | jq -er .data.addProjectV2ItemById.item.id)
    sleep 1
  fi
  while IFS= read -r field; do
    jq -c --arg query "$update_fields" --arg project "$project" --arg item "$item" \
      '{ $query, variables: { $project, $item, field, value } }' <<<"$field" \
      | graphql --input - \
      | jq -e '.data.updateProjectV2ItemFieldValue.projectV2Item.id != null' >/dev/null
    sleep 1
  done < <(jq -c '.fields[]' <<<"$change")
done < <(jq -c '.[]' "$tmp/changes.json")
