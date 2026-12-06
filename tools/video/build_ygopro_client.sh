#!/usr/bin/env bash
# Build the MyCard YGOPro client (Linux) around a given ygopro-core source tree, for record_replay.py.
#
#   build_ygopro_client.sh CORE_SRC OUT_DIR [ASSET_DIR]
#
#   CORE_SRC   ygopro-core source folder (e.g. build/out/src/core, or a fix
#              workspace's out/src/core when the core itself was changed); it is copied, never changed
#   OUT_DIR    client folder to create: ygopro + textures/ fonts/ pics/ lflist.conf system.conf
#   ASSET_DIR  folder with textures/ fonts/ pics/ copied from the MyCard install
#              (default a client asset directory, i.e. reuse the existing client's assets)
#
# Pinned inputs (cached under the local client cache):
#   client   github.com/mycard/ygopro 0d76e26 (the commit the .yrp writer follows; PRO_VERSION 0x1362)
#   irrlicht code.moenext.com/mycard/irrlicht-1.9 20f86d2 (MyCard's modified Irrlicht, as its CI uses)
#   lua      5.4.8 (same tarball and sha256 as the engine build), compiled as C++ like the engine
#   premake  github.com/premake/premake-core b74e4b1, bootstrapped from source
# Build: premake5 gmake --no-audio (no sound in a headless recording), make config=release.
set -euo pipefail

CORE="$(cd "$1" && pwd)"
OUT="$2"
ASSETS="${3:?pass the client asset directory}"
CACHE="${YGOPRO_CLIENT_CACHE:-${XDG_CACHE_HOME:-$HOME/.cache}/ygopro-fix-client}"
CLIENT_COMMIT=0d76e26b30c5ddb0273ee746459506c5719fddb6
IRR_COMMIT=20f86d251624334d53585a1809ea4c7178f72a34
PREMAKE_COMMIT=b74e4b1cb4b59a0e04ae0d2921b3067cdce04dd2
LUA_TGZ="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)/build/vendor/lua-5.4.8.tar.gz"
LUA_SHA=4f18ddae154e793e46eeab727c59ef1c0c0c2b744e7b94219710d76f530629ae

for f in ocgapi.h premake5.lua; do
  [ -f "$CORE/$f" ] || { echo "$CORE: no $f, not a ygopro-core tree" >&2; exit 1; }
done
for d in textures fonts pics; do
  [ -d "$ASSETS/$d" ] || { echo "$ASSETS: no $d/ (copy it from the MyCard install)" >&2; exit 1; }
done
mkdir -p "$CACHE"

checkout() { # url commit dir
  if [ ! -d "$3/.git" ]; then git clone -q --filter=blob:none "$1" "$3"; fi
  git -C "$3" cat-file -e "$2^{commit}" 2>/dev/null || git -C "$3" fetch -q origin
  [ "$(git -C "$3" rev-parse HEAD)" = "$2" ] || git -C "$3" checkout -q --detach "$2"
}
checkout https://github.com/mycard/ygopro.git "$CLIENT_COMMIT" "$CACHE/src"
checkout https://code.moenext.com/mycard/irrlicht-1.9.git "$IRR_COMMIT" "$CACHE/irrlicht"
if [ ! -x "$CACHE/premake-core/bin/release/premake5" ]; then
  checkout https://github.com/premake/premake-core.git "$PREMAKE_COMMIT" "$CACHE/premake-core"
  make -C "$CACHE/premake-core" -f Bootstrap.mak linux -j"$(nproc)" > "$CACHE/premake-build.log" 2>&1 \
    || { tail -30 "$CACHE/premake-build.log"; exit 1; }
fi
echo "$LUA_SHA  $LUA_TGZ" | sha256sum -c --quiet

# source tree: client at the pinned commit + the given core + Lua + Irrlicht + the client's premake scripts
TREE="$(mktemp -d "$CACHE/tree-XXXXXX")"
git -C "$CACHE/src" archive "$CLIENT_COMMIT" | tar -x -C "$TREE"
rm -rf "$TREE/ocgcore" && mkdir "$TREE/ocgcore" && cp -a "$CORE/." "$TREE/ocgcore/" && rm -rf "$TREE/ocgcore/.git"
mkdir "$TREE/lua" && tar -xzf "$LUA_TGZ" -C "$TREE/lua" --strip-components=1
mkdir -p "$TREE/irrlicht" && git -C "$CACHE/irrlicht" archive "$IRR_COMMIT" | tar -x -C "$TREE/irrlicht"
cp -rf "$TREE"/premake/* "$TREE"/
(cd "$TREE" && "$CACHE/premake-core/bin/release/premake5" gmake --no-audio > premake.log 2>&1) \
  || { tail -30 "$TREE/premake.log"; exit 1; }
make -C "$TREE/build" config=release -j"$(nproc)" > "$TREE/make.log" 2>&1 || { tail -40 "$TREE/make.log"; exit 1; }

# client folder
mkdir -p "$OUT"
cp "$TREE/bin/release/YGOPro" "$OUT/ygopro"
for d in textures fonts pics; do
  [ "$(cd "$ASSETS/$d" && pwd)" = "$(cd "$OUT" && pwd)/$d" ] || { rm -rf "$OUT/$d"; cp -r "$ASSETS/$d" "$OUT/$d"; }
done
cp "$TREE/lflist.conf" "$OUT/"
cat > "$OUT/system.conf" <<'EOF'
#config file for headless replay recording (Xvfb); display settings follow the MyCard install
use_d3d = 0
use_image_load_background_thread = 0
antialias = 2
errorlog = 3
textfont = ./fonts/textFont.ttf 14
numfont = ./fonts/numFont.ttf
serverport = 7911
automonsterpos = 0
autospellpos = 0
randompos = 0
autochain = 0
waitchain = 0
showchain = 0
mute_opponent = 0
mute_spectators = 0
use_lflist = 1
default_lflist = 0
default_rule = 0
hide_setname = 0
hide_hint_button = 0
control_mode = 0
draw_field_spell = 1
separate_clear_button = 1
auto_search_limit = -1
search_multiple_keywords = 1
ignore_deck_changes = 0
default_ot = 1
enable_bot_mode = 0
bot_room_public = 0
quick_animation = 0
auto_save_replay = 0
draw_single_chain = 0
solid_selection_line = 0
hide_player_name = 0
prefer_expansion_script = 0
swap_yes_no_button = 0
window_maximized = 0
window_width = 1280
window_height = 720
resize_select_window = 1
resize_popup_menu = 1
enable_sound = 0
enable_music = 0
sound_volume = 0
music_volume = 0
music_mode = 1
EOF
{
  echo "client  mycard/ygopro $CLIENT_COMMIT"
  echo "core    $CORE ($(git -C "$CORE" rev-parse HEAD 2>/dev/null || echo 'not a git checkout'))"
  echo "irrlicht mycard/irrlicht-1.9 $IRR_COMMIT"
  echo "lua     5.4.8 $LUA_SHA"
  echo "premake premake-core $PREMAKE_COMMIT"
  echo "built   $(date -u +%Y-%m-%dT%H:%M:%SZ)  ygopro sha256 $(sha256sum "$OUT/ygopro" | cut -d' ' -f1)"
} > "$OUT/BUILD_INFO.txt"
rm -rf "$TREE"
cat "$OUT/BUILD_INFO.txt"
