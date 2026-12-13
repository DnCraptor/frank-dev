#!/bin/bash
# examples/games/zopa/build.sh [OUT.elf]: Dangerous Dev in the Z0PA Factory, built with tools/fkcc
# (on the board: "run zopa.rsp", the same sources compiled by TinyCC)
set -e
D="$(cd "$(dirname "$0")" && pwd)"
"$D/../../../tools/fkcc" -O2 -w -o "${1:-zopa.elf}" \
    "$D/main.c" "$D/game.c" "$D/gfx.c" "$D/art.c" "$D/puppet.c" "$D/snd.c" "$D/music.c" "$D/levels.c"
