#!/usr/bin/env bash
set -euo pipefail

SC="/home/tux/Schreibtisch/von_Git/bgfx/bgfx/.build/linux64_gcc/bin/shadercRelease"
INC="/home/tux/Schreibtisch/von_Git/bgfx/bgfx/src"

mkdir -p shaders
for profile in spirv 430 wgsl; do
    "$SC" -f vs_tri.sc -o "shaders/vs_${profile}.bin" --type v --platform linux --profile "$profile" -i "$INC" --varyingdef varying.def.sc
    "$SC" -f fs_tri.sc -o "shaders/fs_${profile}.bin" --type f --platform linux --profile "$profile" -i "$INC" --varyingdef varying.def.sc
done

gcc main.c -o main -lbgfx-shared-libRelease -lglfw -lm
