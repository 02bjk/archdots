#!/usr/bin/env bash
set -euo pipefail

TARGET="/tmp/albumart.png"
FALLBACK="$HOME/.config/hypr/hyprlock/icons/pasted-music.png"
MPRIS_PATH="/org/mpris/MediaPlayer2"
PLAYER_IFACE="org.mpris.MediaPlayer2.Player"
ART_STAMP="/tmp/albumart.url"

command -v busctl >/dev/null 2>&1 || exit 1
command -v jq >/dev/null 2>&1 || exit 1
command -v curl >/dev/null 2>&1 || exit 1

set_fallback() {
    [[ -f "$FALLBACK" ]] || return 0
    local tmp
    tmp=$(mktemp --tmpdir albumart.XXXXXX)
    cp -- "$FALLBACK" "$tmp"
    chmod 644 "$tmp"
    mv -f -- "$tmp" "$TARGET"
}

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
                ((. ["mpris:artUrl"] | unwrap) // ""),
                ((. ["xesam:title"]   | unwrap) // ""),
                ((. ["xesam:artist"]  | unwrap) // [] | if type == "array" then .[0] // "" else . end)
              ]
            | @tsv
        '
}

playing_player=""
first_player=""

while IFS= read -r player; do
    [[ -z "$player" ]] && continue
    [[ -z "$first_player" ]] && first_player="$player"

    status=$(get_status "$player" || true)
    if [[ "$status" == "Playing" ]]; then
        playing_player="$player"
        break
    fi
done < <(list_players)

# Album art is only displayed for an actively playing player.
if [[ -z "$playing_player" ]]; then
    set_fallback
    rm -f -- "$ART_STAMP"
    printf '%s\n' "$TARGET"
    exit 0
fi

IFS=$'\t' read -r art_url _title _artist <<< "$(get_metadata "$playing_player" || true)"

[[ -n "$art_url" ]] || {
    set_fallback
    rm -f -- "$ART_STAMP"
    printf '%s\n' "$TARGET"
    exit 0
}

if [[ "$art_url" == https://open.spotify.com/image/* ]]; then
    art_url="https://i.scdn.co/image/${art_url#https://open.spotify.com/image/}"
fi

# Same track/artwork: nothing to download or replace.
if [[ -f "$ART_STAMP" && -f "$TARGET" ]] && [[ "$(<"$ART_STAMP")" == "$art_url" ]]; then
    printf '%s\n' "$TARGET"
    exit 0
fi

tmp_download=$(mktemp --suffix=.download)
tmp_png="${tmp_download}.png"
cleanup() {
    rm -f -- "$tmp_download" "$tmp_png"
}
trap cleanup EXIT

if ! curl -fLsS --max-time 8 --retry 1 --retry-delay 0 \
    --output "$tmp_download" "$art_url"; then
    set_fallback
    rm -f -- "$ART_STAMP"
    printf '%s\n' "$TARGET"
    exit 0
fi

if command -v magick >/dev/null 2>&1; then
    if ! magick "$tmp_download" "$tmp_png" >/dev/null 2>&1; then
        set_fallback
        rm -f -- "$ART_STAMP"
        printf '%s\n' "$TARGET"
        exit 0
    fi
    chmod 644 "$tmp_png"
    mv -f -- "$tmp_png" "$TARGET"
else
    chmod 644 "$tmp_download"
    mv -f -- "$tmp_download" "$TARGET"
fi

printf '%s\n' "$art_url" > "$ART_STAMP"
chmod 644 "$ART_STAMP"
printf '%s\n' "$TARGET"
