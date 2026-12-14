#!/usr/bin/env bash
set -euo pipefail

mode=${1:-preview}
case "$mode" in
  preview|public-preview|apply) ;;
  *) printf 'Uso: bash %s [preview|public-preview|apply]\n' "$0" >&2; exit 2 ;;
esac

root=$(cd -- "$(dirname -- "$0")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
manifest=$tmp/manifest.json
perl "$root/scripts/m00-github-manifest.pl" >"$manifest"
repo=$(jq -r .repository "$manifest")
api="repos/$repo"
host=github.com
issues=$tmp/issues.json
milestones=$tmp/milestones.json
labels=$tmp/labels.json
changes=$tmp/changes.jsonl

die() { printf '%s\n' "$*" >&2; exit 1; }

get() {
  local path=$1
  if [[ $mode == public-preview ]]; then
    curl --silent --show-error --fail-with-body "https://api.github.com/$path"
  else
    gh api --hostname "$host" --method GET "$path"
  fi
}

list() {
  local path=$1 page=1 count
  local separator='?'
  [[ $path != *\?* ]] || separator='&'
  while true; do
    get "$path${separator}per_page=100&page=$page" >"$tmp/page.json" || return
    count=$(jq -er 'if type == "array" then length else error("Expected an array") end' \
      "$tmp/page.json") || return
    cat "$tmp/page.json"
    (( count == 100 )) || break
    page=$((page + 1))
  done | jq -cs 'add // []'
}

write_api() {
  local method=$1 path=$2 payload=$3
  local result
  result=$(gh api --hostname "$host" --method "$method" "$path" --input - <<<"$payload") \
    || die "Falha em $method $path. Refaça a prévia antes de retomar."
  sleep 1
  printf '%s\n' "$result"
}

index_by_id() {
  local pattern=$1
  jq --arg pattern "$pattern" '
    [ .[] | . as $record | (.title | capture($pattern)) | {id, record: $record} ]
    | group_by(.id)
    | map(if length == 1 then {key: .[0].id, value: .[0].record}
          else error("ID duplicado: \(.[0].id)") end) | from_entries
  '
}

remember() {
  local index=$1 id=$2 record=$3
  jq --arg id "$id" --argjson record "$record" '.[$id] = $record' "$index" >"$tmp/index.json"
  mv -- "$tmp/index.json" "$index"
}

record_change() {
  jq -cn --arg operation "$1" --arg id "$2" --arg detail "${3:-}" \
    '{$operation, $id, $detail}' >>"$changes"
}

issue_number() { jq -er --arg id "$1" '.[$id].number' "$issues"; }
issue_api_id() { jq -er --arg id "$1" '.[$id].id' "$issues"; }

current_parent() {
  local number=$1 result
  if result=$(get "$api/issues/$number/parent" 2>"$tmp/parent-error"); then
    jq -er .id <<<"$result"
  elif grep -qE 'HTTP 404|returned error: 404' "$tmp/parent-error"; then
    printf 'null\n'
  else
    cat "$tmp/parent-error" >&2
    return 1
  fi
}

dependencies_section() {
  local deps=$1 dep
  if [[ $(jq length <<<"$deps") == 0 ]]; then
    printf 'Nenhuma dependência no DAG.\n'
    return
  fi
  while IFS= read -r dep; do
    printf -- '- %s (#%s)\n' "$dep" "$(issue_number "$dep")"
  done < <(jq -r '.[]' <<<"$deps")
}

update_dependencies_body() {
  local spec=$1 record=$2 deps=$3
  jq -nr --argjson spec "$spec" --argjson record "$record" --arg contents "$deps" '
    def start_marker: "<!-- m00-dependencies:start -->";
    def end_marker: "<!-- m00-dependencies:end -->";
    def section: start_marker + "\n" + $contents + "\n" + end_marker;
    ($record.body // "") as $body
    | if ($body | contains(start_marker) or contains(end_marker)) then
        ($body | split(start_marker)) as $parts
        | if ($parts | length) != 2 or ($parts[0] | contains(end_marker))
          then error("Marcadores de dependências inválidos em \($spec.id)")
          else ($parts[1] | split(end_marker)) as $tail
          | if ($tail | length) != 2 then error("Marcadores incompletos em \($spec.id)")
            else $parts[0] + section + $tail[1] end end
      else $body + "\n\n## Dependências\n\n" + section end
  '
}

# Index complete API inventories before deciding which records to create.
list "$api/issues?state=all" | jq -c 'map(select(has("pull_request") | not))' \
  | index_by_id '^\[(?<id>(?:M00-T|EP-|F)[^]]+)\]' >"$issues"
list "$api/milestones?state=all" | index_by_id '^\[?(?<id>M0[0-8])(?:\]|[[:space:]]|$)' \
  >"$milestones"
list "$api/labels" | jq -c 'map({key: .name, value: .}) | from_entries' >"$labels"
: >"$changes"

while IFS= read -r label; do
  name=$(jq -r .name <<<"$label")
  if ! jq -e --arg name "$name" 'has($name)' "$labels" >/dev/null; then
    record_change create-label "$name"
  fi
done < <(jq -c '.labels[]' "$manifest")

while IFS= read -r milestone; do
  id=$(jq -r .id <<<"$milestone")
  if ! jq -e --arg id "$id" 'has($id)' "$milestones" >/dev/null; then
    record_change create-milestone "$id" "$(jq -r .title <<<"$milestone")"
  elif ! jq -e --arg id "$id" '.[$id].state == "open"' "$milestones" >/dev/null; then
    die "Milestone $id está fechado. Reconcile com o proprietário."
  fi
done < <(jq -c '.milestones[]' "$manifest")

while IFS= read -r spec; do
  id=$(jq -r .id <<<"$spec")
  existing=$(jq -c --arg id "$id" '.[$id]' "$issues")
  milestone=$(jq -r .milestone <<<"$spec")
  label="type:$(jq -r .kind <<<"$spec")"
  status=$(jq -r .status <<<"$spec")
  if [[ $existing == null ]]; then
    record_change create-issue "$id" "$(jq -r .title <<<"$spec")"
    [[ $status != Done ]] || record_change close-completed "$id"
    jq -cn '[]' >"$tmp/deps-$id.json"
    printf 'null\n' >"$tmp/parent-$id"
    [[ $id != M00-T* ]] || record_change link-body "$id"
  else
    milestone_number=$(jq -c --arg id "$milestone" '.[$id].number' "$milestones")
    jq -e --argjson number "$milestone_number" --arg label "$label" --arg status "$status" '
      $number != null and .milestone.number == $number and any(.labels[]; .name == $label)
      and ($status != "Done" or .state == "open" or .state_reason == "completed")
    ' <<<"$existing" >/dev/null || die "Milestone, label ou encerramento divergente em $id."
    if [[ $status == Done && $(jq -r .state <<<"$existing") == open ]]; then
      record_change close-completed "$id"
    fi
    number=$(jq -r .number <<<"$existing")
    current_parent "$number" >"$tmp/parent-$id"
    # Roadmap issues expect no blockers, so observed blockers must still be checked.
    list "$api/issues/$number/dependencies/blocked_by" \
      | jq -c 'map(.id)' >"$tmp/deps-$id.json"
    if [[ $id == M00-T* ]]; then
      deps=$(jq -c .dependencies <<<"$spec")
      if jq -e --argjson deps "$deps" \
        '. as $index | all($deps[]; . as $id | $index | has($id))' "$issues" >/dev/null; then
        body=$(update_dependencies_body "$spec" "$existing" "$(dependencies_section "$deps")")
        if [[ $body != "$(jq -r '.body // ""' <<<"$existing")" ]]; then
          record_change link-body "$id"
        fi
      else
        record_change link-body "$id"
      fi
    fi
  fi

  parent=$(jq -r .parent <<<"$spec")
  observed_parent=$(cat "$tmp/parent-$id")
  if [[ $parent != null ]]; then
    expected_parent=$(jq -c --arg id "$parent" '.[$id].id' "$issues")
    if [[ $observed_parent == null ]]; then
      record_change add-sub-issue "$id" "$parent"
    elif [[ $expected_parent != "$observed_parent" ]]; then
      die "Hierarquia divergente em $id."
    fi
  elif [[ $observed_parent != null ]]; then
    die "Pai inesperado em $id."
  fi

  deps=$(jq -c .dependencies <<<"$spec")
  jq -e --argjson deps "$deps" --slurpfile index "$issues" '
    [ $deps[] as $id | $index[0][$id].id | select(. != null) ] as $expected
    | length == (unique | length)
      and all(.[]; . as $edge | $expected | index($edge) != null)
  ' "$tmp/deps-$id.json" >/dev/null || die "Dependência fora do DAG em $id."
  while IFS= read -r dependency; do
    dep_id=$(jq -c --arg dep "$dependency" '.[$dep].id' "$issues")
    if ! jq -e --argjson dep "$dep_id" 'index($dep) != null' "$tmp/deps-$id.json" >/dev/null; then
      record_change add-blocked-by "$id" "$dependency"
    fi
  done < <(jq -r '.[]' <<<"$deps")
done < <(jq -c '.issues[]' "$manifest")

jq -s 'group_by(.operation) | map({operation: .[0].operation, count: length})' "$changes" >&2
cat "$changes"
[[ $mode == apply ]] || exit 0

while IFS= read -r change; do
  operation=$(jq -r .operation <<<"$change")
  id=$(jq -r .id <<<"$change")
  case "$operation" in
    create-label)
      payload=$(jq -c --arg id "$id" '.labels[] | select(.name == $id)' "$manifest")
      write_api POST "$api/labels" "$payload" >/dev/null ;;
    create-milestone)
      payload=$(jq -c --arg id "$id" '.milestones[] | select(.id == $id) | del(.id)' "$manifest")
      remember "$milestones" "$id" "$(write_api POST "$api/milestones" "$payload")" ;;
    create-issue)
      spec=$(jq -c --arg id "$id" '.issues[] | select(.id == $id)' "$manifest")
      milestone_id=$(jq -r .milestone <<<"$spec")
      number=$(jq -er --arg id "$milestone_id" '.[$id].number' "$milestones")
      payload=$(jq -c --argjson number "$number" \
        '{title, body, milestone: $number, labels: ["type:\(.kind)"]}' <<<"$spec")
      remember "$issues" "$id" "$(write_api POST "$api/issues" "$payload")" ;;
  esac
done <"$changes"

while IFS= read -r change; do
  operation=$(jq -r .operation <<<"$change")
  id=$(jq -r .id <<<"$change")
  detail=$(jq -r .detail <<<"$change")
  case "$operation" in
    add-sub-issue)
      payload=$(jq -cn --argjson id "$(issue_api_id "$id")" \
        '{sub_issue_id: $id, replace_parent: false}')
      write_api POST "$api/issues/$(issue_number "$detail")/sub_issues" "$payload" >/dev/null ;;
    add-blocked-by)
      payload=$(jq -cn --argjson id "$(issue_api_id "$detail")" '{issue_id: $id}')
      write_api POST "$api/issues/$(issue_number "$id")/dependencies/blocked_by" \
        "$payload" >/dev/null ;;
    close-completed)
      write_api PATCH "$api/issues/$(issue_number "$id")" \
        '{"state":"closed","state_reason":"completed"}' >/dev/null ;;
    link-body)
      spec=$(jq -c --arg id "$id" '.issues[] | select(.id == $id)' "$manifest")
      # Reload the latest body to preserve edits outside the generated section.
      record=$(get "$api/issues/$(issue_number "$id")")
      deps=$(jq -c .dependencies <<<"$spec")
      body=$(update_dependencies_body "$spec" "$record" "$(dependencies_section "$deps")")
      payload=$(jq -cn --arg body "$body" '{$body}')
      write_api PATCH "$api/issues/$(issue_number "$id")" "$payload" >/dev/null ;;
  esac
done <"$changes"

printf 'Aplicação concluída. Repita preview para verificar o estado remoto.\n' >&2
