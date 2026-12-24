#!/bin/sh
# Defi can move only the active workspace. Remember the original display
# before focusing the named workspace, then advance at most one circuit.
set -eu
name=${1:?workspace name required}
state=$(defi list-workspaces --json)
target=$(printf '%s' "$state" | jq -er '.focusedMonitorID')
remaining=$(printf '%s' "$state" | jq -er '.monitors | length')
defi workspace "$name" --wait

while [ "$remaining" -gt 0 ]; do
    # Stop if focus changed, so we never intentionally move a different workspace.
    current=$(defi list-workspaces --json | jq -er --arg name "$name" '
        .monitors[] | select(.focused and any(.workspaces[]; .active and .name == $name)) | .id')
    [ "$current" != "$target" ] || exit 0
    remaining=$((remaining - 1))
    [ "$remaining" -gt 0 ] || exit 1
    defi move-workspace-to-monitor next --wait
    defi workspace "$name" --wait
done
