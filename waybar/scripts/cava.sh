#!/usr/bin/env bash
BARS=("▁" "▂" "▃" "▄" "▅" "▆" "▇" "█")
CAVA_CONFIG="$HOME/.config/cava/config"

cava -p "$CAVA_CONFIG" | while IFS=";" read -r -a values; do
    out=""
    for v in "${values[@]}"; do
        [ -z "$v" ] && continue
        out+="${BARS[$v]}"
    done
    echo "$out"
done
