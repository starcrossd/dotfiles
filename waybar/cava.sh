#!/bin/bash

pkill -x cava 2>/dev/null
sleep 2

stdbuf -oL cava -p ~/.config/cava/waybar 2>/dev/null | python3 -c "
import sys

chars = '▁▂▃▄▅▆▇█'

for line in sys.stdin:
    line = line.strip()
    if not line:
        continue
    vals = line.split(';')
    out = ''
    for v in vals:
        try:
            i = max(0, min(7, int(v)))
            out += chars[i]
        except ValueError:
            pass
    print(out, flush=True)
"

