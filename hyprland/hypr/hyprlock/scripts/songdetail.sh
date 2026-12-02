#!/usr/bin/env bash
set -euo pipefail

MPRIS_PATH="/org/mpris/MediaPlayer2"
PLAYER_IFACE="org.mpris.MediaPlayer2.Player"

command -v busctl >/dev/null 2>&1 || exit 1
command -v jq >/dev/null 2>&1 || exit 1

list_players() {
    busctl --user --no-pager --no-legend --acquired list 2>/dev/null |
        awk '$1 ~ /^org\.mpris\.MediaPlayer2\./ {print $1}'
}

get_status() {
    busctl --user --json=short get-property \
        "$1" "$MPRIS_PATH" "$PLAYER_IFACE" PlaybackStatus 2>/dev/null |
        jq -r '.data // empty'
}

get_metadata() {
    busctl --user --json=short get-property \
        "$1" "$MPRIS_PATH" "$PLAYER_IFACE" Metadata 2>/dev/null |
        jq -r '
            def unwrap:
                if type == "object" and has("data") then .data else . end;

            (.data // []) as $entries
            | if ($entries | type) == "object" then $entries
              elif ($entries | type) == "array" then
                  reduce $entries[] as $entry ({ };
                      if ($entry | type) == "array" and ($entry | length) >= 2
                      then . + {($entry[0]): $entry[1]}
                      else .
                      end)
              else {}
              end
            | [
                ((. ["xesam:artist"] | unwrap) // [] | if type == "array" then .[0] // "" else . end),
                ((. ["xesam:title"]  | unwrap) // "")
              ]
            | @tsv
        '
}

first_player=""
playing_player=""
playing_status=""

while IFS= read -r player; do
    [[ -z "$player" ]] && continue
    [[ -z "$first_player" ]] && first_player="$player"

    status=$(get_status "$player" || true)
    if [[ "$status" == "Playing" ]]; then
        playing_player="$player"
        playing_status="$status"
        break
    fi
done < <(list_players)

# Preserve the original behavior when nothing is playing: show the first player.
selected_player="$playing_player"
selected_status="$playing_status"
if [[ -z "$selected_player" ]]; then
    selected_player="$first_player"
    [[ -n "$selected_player" ]] && selected_status=$(get_status "$selected_player" || true)
fi

[[ -n "$selected_player" ]] || {
    printf ' \n'
    exit 0
}

IFS=$'\t' read -r artist title <<< "$(get_metadata "$selected_player" || true)"

if [[ "$selected_status" == "Playing" ]]; then
    if [[ -n "$artist" && -n "$title" ]]; then
        printf '| %s - %s\n' "$artist" "$title"
    elif [[ -n "$title" ]]; then
        printf '| %s\n' "$title"
    elif [[ -n "$artist" ]]; then
        printf '| %s\n' "$artist"
    else
        printf ' \n'
    fi
else
    if [[ -n "$artist" && -n "$title" ]]; then
        printf '| %s - %s (status: %s)\n' "$artist" "$title" "$selected_status"
    elif [[ -n "$title" ]]; then
        printf '| %s (status: %s)\n' "$title" "$selected_status"
    elif [[ -n "$artist" ]]; then
        printf '| %s (status: %s)\n' "$artist" "$selected_status"
    else
        printf ' \n'
    fi
fi
