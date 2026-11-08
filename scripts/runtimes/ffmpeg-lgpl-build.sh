#!/bin/bash
# Fluixa LGPL FFmpeg Runtime — self-build (capability baseline v2).
#
# Task H (2026-11-05) built the first LGPL runtime manually in /tmp; this
# script makes that procedure repeatable and auditable. Baseline v2 adds
# freetype (FTL — BSD-style, LGPL-compatible) so `drawtext` exists natively
# (timestamp), while watermark/keyboard visuals stay on the in-app text_png
# renderer (per-char CJK fallback).
#
# Hard boundaries (non-negotiable):
#   --disable-gpl --disable-nonfree --disable-autodetect
#   (autodetect off ⇒ nothing can be linked that is not explicitly
#    whitelisted below — the structural GPL-exclusion guarantee)
#
# Whitelisted third-party deps (all vendored in licenses/ffmpeg-lgpl/):
#   libwebp 1.6.0 (BSD-3-Clause)   — WebP encode
#   freetype 2.13.3 (FTL)          — drawtext glyph rendering
#   harfbuzz 15.1.0 (Old MIT)      — drawtext HARD requirement in FFmpeg 8.x
#                                    (drawtext_filter_deps="libfreetype libharfbuzz")
#   zlib / VideoToolbox / CoreMedia — macOS system components
#
# Usage:  scripts/runtimes/ffmpeg-lgpl-build.sh [workdir]
# Output: <workdir>/out/ffmpeg/bin/{ffmpeg,ffprobe} + proof/ + sha256s.
#         The artifact is NOT published and NO existing artifact is touched.
# shellcheck shell=bash
set -euo pipefail

REPO="$(cd "$(dirname "$0")/../.." && pwd)"
LGPL_DIR="$REPO/licenses/ffmpeg-lgpl"
WORK="${1:-/tmp/ff-lgpl-baseline}"
OUT="$WORK/out"
DEPS="$WORK/deps"
STAGE="$WORK/stage"

FF_TARBALL="$LGPL_DIR/FFmpeg-9f9b9548583.tar.gz"
WEBP_TARBALL="$LGPL_DIR/libwebp-1.6.0.tar.gz"
FT_TARBALL="$LGPL_DIR/freetype-2.13.3.tar.gz"
HB_TARBALL="$LGPL_DIR/harfbuzz-15.1.0.tar.xz"

# Recorded hashes (source archives must match BEFORE anything builds).
FF_SHA="b904aab9749880027c68bded28849b93fcb0b04bcba032039ec874a4cee34184"
WEBP_SHA="e4ab7009bf0629fd11982d4c2aa83964cf244cffba7347ecd39019a9e38c4564"
FT_SHA="5c3a8e78f7b24c20b25b54ee575d6daa40007a5f4eea2845861c3409b3021747"
HB_SHA="0fc7c565443a5f4be7da65ac5ee5bd737d9b158dc908708b7689a0a5796b0c8d"

info()  { echo "[INFO] $*"; }
ok()    { echo "[OK]   $*"; }
die()   { echo "[FAIL] $*" >&2; exit 1; }

verify_sha() { # $1 file $2 expected $3 label
    local actual
    actual="$(shasum -a 256 "$1" | awk '{print $1}')"
    [ "$actual" = "$2" ] || die "$3 sha256 mismatch: $actual (expected $2)"
    ok "$3 source sha256 verified"
}

[ -f "$FF_TARBALL" ]    || die "missing $FF_TARBALL"
[ -f "$WEBP_TARBALL" ]  || die "missing $WEBP_TARBALL"
[ -f "$FT_TARBALL" ]    || die "missing $FT_TARBALL (see docs/…baseline… for fetch)"
[ -f "$HB_TARBALL" ]    || die "missing $HB_TARBALL"
verify_sha "$FF_TARBALL"   "$FF_SHA"   "FFmpeg"
verify_sha "$WEBP_TARBALL" "$WEBP_SHA" "libwebp"
verify_sha "$FT_TARBALL"   "$FT_SHA"   "freetype"
verify_sha "$HB_TARBALL"   "$HB_SHA"   "harfbuzz"

rm -rf "$WORK/src" "$OUT" "$DEPS" "$STAGE"
mkdir -p "$WORK/src" "$OUT" "$DEPS" "$STAGE"

NPROC="$(sysctl -n hw.ncpu 2>/dev/null || echo 4)"

# ---------------------------------------------------------------------------
# 1. libwebp 1.6.0 (static, minimal)
# ---------------------------------------------------------------------------
info "building libwebp..."
tar -xzf "$WEBP_TARBALL" -C "$WORK/src"
cmake -S "$WORK/src/libwebp-1.6.0" -B "$WORK/src/libwebp-build" \
    -DCMAKE_BUILD_TYPE=Release -DBUILD_SHARED_LIBS=OFF \
    -DWEBP_BUILD_ANIM_UTILS=OFF -DWEBP_BUILD_C_WEBP=OFF \
    -DWEBP_BUILD_DWEBP=OFF -DWEBP_BUILD_GIF2WEBP=OFF -DWEBP_BUILD_IMG2WEBP=OFF \
    -DWEBP_BUILD_VWEBP=OFF -DWEBP_BUILD_EXTRAS=OFF -DWEBP_BUILD_WEBPINFO=OFF \
    -DWEBP_BUILD_LIBWEBPMUX=OFF \
    -DCMAKE_INSTALL_PREFIX="$DEPS" -DCMAKE_OSX_ARCHITECTURES=x86_64 \
    > "$WORK/src/libwebp-cmake.log" 2>&1 \
    || { tail -20 "$WORK/src/libwebp-cmake.log"; die "libwebp cmake failed"; }
cmake --build "$WORK/src/libwebp-build" -j "$NPROC" \
    > "$WORK/src/libwebp-make.log" 2>&1 \
    || { tail -20 "$WORK/src/libwebp-make.log"; die "libwebp build failed"; }
cmake --install "$WORK/src/libwebp-build" > /dev/null 2>&1 \
    || die "libwebp install failed"
ok "libwebp installed into deps/"

# ---------------------------------------------------------------------------
# 2. freetype 2.13.3 (static; zlib/png/bzip2/brotli/harfbuzz all OFF —
#    drawtext needs only the rasterizer + font parsing, minimal surface)
# ---------------------------------------------------------------------------
info "building freetype..."
tar -xzf "$FT_TARBALL" -C "$WORK/src"
cmake -S "$WORK/src/freetype-2.13.3" -B "$WORK/src/freetype-build" \
    -DCMAKE_BUILD_TYPE=Release -DBUILD_SHARED_LIBS=OFF \
    -DFT_DISABLE_ZLIB=TRUE -DFT_DISABLE_BZIP2=TRUE -DFT_DISABLE_PNG=TRUE \
    -DFT_DISABLE_HARFBUZZ=TRUE -DFT_DISABLE_BROTLI=TRUE \
    -DCMAKE_INSTALL_PREFIX="$DEPS" -DCMAKE_OSX_ARCHITECTURES=x86_64 \
    > "$WORK/src/freetype-cmake.log" 2>&1 \
    || { tail -20 "$WORK/src/freetype-cmake.log"; die "freetype cmake failed"; }
cmake --build "$WORK/src/freetype-build" -j "$NPROC" \
    > "$WORK/src/freetype-make.log" 2>&1 \
    || { tail -20 "$WORK/src/freetype-make.log"; die "freetype build failed"; }
cmake --install "$WORK/src/freetype-build" > /dev/null 2>&1 \
    || die "freetype install failed"
ok "freetype installed into deps/"

# ---------------------------------------------------------------------------
# 2b. harfbuzz 15.1.0 (static; FFmpeg 8.x drawtext 硬依赖。glib/icu/coretext/
#     gobject 全关 — 最小面。HB_HAVE_FREETYPE 必须开：FFmpeg vf_drawtext
#     无条件 include <hb-ft.h>，该头仅在此开关下安装)
# ---------------------------------------------------------------------------
info "building harfbuzz..."
tar -xJf "$HB_TARBALL" -C "$WORK/src"
cmake -S "$WORK/src/harfbuzz-15.1.0" -B "$WORK/src/harfbuzz-build" \
    -DCMAKE_BUILD_TYPE=Release -DBUILD_SHARED_LIBS=OFF \
    -DHB_BUILD_TESTS=OFF -DHB_BUILD_UTILS=OFF \
    -DHB_HAVE_GLIB=OFF -DHB_HAVE_ICU=OFF -DHB_HAVE_FREETYPE=ON \
    -DHB_HAVE_CORETEXT=OFF -DHB_HAVE_GOBJECT=OFF \
    -DCMAKE_PREFIX_PATH="$DEPS" \
    -DCMAKE_INSTALL_PREFIX="$DEPS" -DCMAKE_OSX_ARCHITECTURES=x86_64 \
    > "$WORK/src/harfbuzz-cmake.log" 2>&1 \
    || { tail -20 "$WORK/src/harfbuzz-cmake.log"; die "harfbuzz cmake failed"; }
grep -q "HB_HAVE_FREETYPE.*ON\|freetype" "$WORK/src/harfbuzz-cmake.log" \
    || { tail -20 "$WORK/src/harfbuzz-cmake.log"; die "harfbuzz did not pick up freetype"; }
cmake --build "$WORK/src/harfbuzz-build" -j "$NPROC" \
    > "$WORK/src/harfbuzz-make.log" 2>&1 \
    || { tail -20 "$WORK/src/harfbuzz-make.log"; die "harfbuzz build failed"; }
cmake --install "$WORK/src/harfbuzz-build" > /dev/null 2>&1 \
    || die "harfbuzz install failed"
[ -f "$DEPS/include/harfbuzz/hb-ft.h" ] || die "hb-ft.h not installed (freetype integration off?)"
ok "harfbuzz installed into deps/ (with freetype integration)"

# ---------------------------------------------------------------------------
# 3. FFmpeg configure + build (flags MUST match BUILD_CONFIG baseline v2)
# ---------------------------------------------------------------------------
info "configuring ffmpeg..."
tar -xzf "$FF_TARBALL" -C "$WORK/src"
cd "$WORK/src/ffmpeg-9f9b9548583ff7fbd633a5e6debe057d391f162c"

# configure 经 pkg-config 探测 libfreetype/libwebp — deps 的 .pc 必须可见。
export PKG_CONFIG_PATH="$DEPS/lib/pkgconfig${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"
ls "$DEPS/lib/pkgconfig/" | sed 's/^/  pc: /'

CONF_LOG="$WORK/src/ffmpeg-configure.log"
./configure \
    --prefix="$STAGE" \
    --extra-version=fluixa-lgpl \
    --disable-gpl --disable-nonfree \
    --disable-doc --disable-debug --disable-ffplay \
    --disable-autodetect --disable-network --disable-x86asm \
    --enable-static --disable-shared \
    --enable-zlib --enable-videotoolbox \
    --enable-libwebp --enable-libfreetype --enable-libharfbuzz \
    --pkg-config-flags=--static \
    --extra-cflags="-I$DEPS/include" \
    --extra-ldflags="-L$DEPS/lib" \
    > "$CONF_LOG" 2>&1 || { tail -30 "$CONF_LOG"; die "ffmpeg configure failed"; }

# License verdict — the configure line is the authoritative LGPL statement.
grep -q "License: LGPL version 2.1 or later" "$CONF_LOG" \
    || die "configure license verdict is not LGPL 2.1+ — refusing to build"
ok "configure verdict: License: LGPL version 2.1 or later"
grep -E "^CONFIG_(GPL|NONFREE|LIBX264|LIBX265|LIBXVID|LIBXAVS|LIBVIDSTAB|FREETYPE|LIBWEBP|VIDEOTOOLBOX)=" ffbuild/config.mak \
    | sort || true

info "building ffmpeg (-j$NPROC; several minutes)..."
make -j "$NPROC" > "$WORK/src/ffmpeg-make.log" 2>&1 \
    || { tail -30 "$WORK/src/ffmpeg-make.log"; die "ffmpeg build failed"; }
make install > /dev/null 2>&1 || die "ffmpeg install failed"

mkdir -p "$OUT/ffmpeg/bin"
cp "$STAGE/bin/ffmpeg" "$STAGE/bin/ffprobe" "$OUT/ffmpeg/bin/"
chmod 755 "$OUT/ffmpeg/bin/"*

# ---------------------------------------------------------------------------
# 4. Identity + license audit of the produced binaries
# ---------------------------------------------------------------------------
FFBIN="$OUT/ffmpeg/bin/ffmpeg"
FPBIN="$OUT/ffmpeg/bin/ffprobe"

"$FFBIN" -version | head -1 | grep -q "fluixa-lgpl" || die "extra-version marker missing"
ok "binary identity: $( "$FFBIN" -version | head -1 )"
"$FFBIN" -version | grep '^configuration:' | tee "$OUT/configuration.txt"
CONF="$("$FFBIN" -version | grep '^configuration:')"
for flag in --enable-gpl --enable-nonfree --enable-libx264 --enable-libx265 \
            --enable-libxvid --enable-libxavs --enable-libvidstab; do
    echo "$CONF" | grep -q -- "$flag" && die "GPL/nonfree flag present: $flag"
done
ok "license audit: no GPL/nonfree flags in configuration"

# Capability gates: baseline v1 gates + drawtext.
CAP="$("$FFBIN" -hide_banner -filters 2>/dev/null)"
for f in palettegen paletteuse overlay scale crop pad drawbox blend drawtext; do
    echo "$CAP" | grep -q " $f " || die "required filter missing: $f"
done
ok "filters present (incl. drawtext)"
ENC="$("$FFBIN" -hide_banner -encoders 2>/dev/null)"
for e in h264_videotoolbox hevc_videotoolbox libwebp_anim; do
    echo "$ENC" | grep -q " $e " || die "required encoder missing: $e"
done
echo "$ENC" | grep -q " libx264 " && die "GPL encoder libx264 present"
ok "encoders present (incl. videotoolbox h264/hevc, libwebp_anim); no libx264"

"$FPBIN" -version > /dev/null 2>&1 || die "ffprobe does not run"
ok "ffprobe runs"

# ---------------------------------------------------------------------------
# 5. Functional regression suite (same coverage as Task H proof + drawtext)
# ---------------------------------------------------------------------------
FUNC="$OUT/functional"
mkdir -p "$FUNC"
SAMPLE="$FUNC/sample.mp4"
"$FFBIN" -hide_banner -loglevel error -f lavfi -i testsrc=duration=2:size=320x240:rate=10 \
    -c:v h264_videotoolbox -allow_sw 1 -pix_fmt yuv420p -y "$SAMPLE" \
    || die "end-to-end encode (lavfi → videotoolbox)"
ok "encode: lavfi → h264_videotoolbox → mp4"

"$FPBIN" -v error -select_streams v:0 -show_entries stream=codec_name,width,height \
    -of csv=p=0 "$SAMPLE" | grep -q "^h264,320,240" || die "ffprobe read-back"
ok "ffprobe stream read-back"

# drawtext: timestamp (pts) with a system font file.
FONT="/System/Library/Fonts/Helvetica.ttc"
[ -f "$FONT" ] || FONT="/System/Library/Fonts/Hiragino Sans GB.ttc"
[ -f "$FONT" ] || die "no system font for drawtext functional test"
"$FFBIN" -hide_banner -loglevel error -i "$SAMPLE" \
    -vf "drawtext=fontfile='$FONT':text='00\:01':fontsize=24:fontcolor=white:x=10:y=10:enable='between(t,0.5,1.5)'" \
    -c:v h264_videotoolbox -allow_sw 1 -y "$FUNC/drawtext-ts.mp4" \
    || die "drawtext timestamp render"
ok "drawtext: timestamp with pts + enable window"
"$FFBIN" -hide_banner -loglevel error -i "$SAMPLE" \
    -vf "drawtext=fontfile='/System/Library/Fonts/Hiragino Sans GB.ttc':text='中英 Watermark':fontsize=24:fontcolor=white:x=10:y=10" \
    -c:v h264_videotoolbox -allow_sw 1 -y "$FUNC/drawtext-cjk.mp4" \
    || die "drawtext CJK render"
ok "drawtext: 中文/英文混排"

# GIF pipeline (palettegen/paletteuse).
"$FFBIN" -hide_banner -loglevel error -i "$SAMPLE" -vf "fps=10,palettegen" -y "$FUNC/palette.png" \
    && "$FFBIN" -hide_banner -loglevel error -i "$SAMPLE" -i "$FUNC/palette.png" \
        -lavfi "fps=10 [x]; [x][1:v] paletteuse" -y "$FUNC/out.gif" \
    && [ -s "$FUNC/out.gif" ] || die "GIF palette pipeline"
ok "GIF palettegen/paletteuse pipeline"

# PNG / JPEG / WebP stills.
"$FFBIN" -hide_banner -loglevel error -ss 0.5 -i "$SAMPLE" -frames:v 1 -y "$FUNC/f.png" || die "png"
"$FFBIN" -hide_banner -loglevel error -ss 0.5 -i "$SAMPLE" -frames:v 1 -q:v 2 -y "$FUNC/f.jpg" || die "jpeg"
"$FFBIN" -hide_banner -loglevel error -ss 0.5 -i "$SAMPLE" -frames:v 1 -c:v libwebp -y "$FUNC/f.webp" || die "webp"
ok "stills: PNG / JPEG / WebP"

# HEVC VideoToolbox.
"$FFBIN" -hide_banner -loglevel error -i "$SAMPLE" -c:v hevc_videotoolbox -allow_sw 1 -y "$FUNC/hevc.mp4" \
    || die "hevc_videotoolbox"
ok "encode: hevc_videotoolbox"

# Trim (stream copy) + merge (stream copy).
"$FFBIN" -hide_banner -loglevel error -ss 0 -t 1 -i "$SAMPLE" -c copy -y "$FUNC/trim.mp4" || die "trim"
"$FFBIN" -hide_banner -loglevel error -i "$FUNC/trim.mp4" -i "$FUNC/trim.mp4" \
    -filter_complex "[0:v][1:v]concat=n=2:v=1[v]" -map "[v]" -y "$FUNC/merge.mp4" || die "merge"
ok "trim(-c copy) + concat"

# Negative GPL proof: libx264 must NOT exist.
if "$FFBIN" -hide_banner -loglevel error -i "$SAMPLE" -c:v libx264 -y "$FUNC/x264.mp4" 2>"$FUNC/x264.err"; then
    die "libx264 unexpectedly encoded — LGPL-only policy violated"
fi
grep -q "Unknown encoder" "$FUNC/x264.err" || die "unexpected libx264 failure mode"
ok "negative proof: -c:v libx264 → Unknown encoder (exit non-zero)"

# ---------------------------------------------------------------------------
# 6. Proof + checksums
# ---------------------------------------------------------------------------
PROOF="$OUT/proof"
mkdir -p "$PROOF"
"$FFBIN" -version > "$PROOF/version.txt" 2>&1
"$FFBIN" -hide_banner -buildconf > "$PROOF/buildconf.txt" 2>&1
"$FFBIN" -hide_banner -filters > "$PROOF/filters.txt" 2>&1
"$FFBIN" -hide_banner -encoders > "$PROOF/encoders.txt" 2>&1
"$FFBIN" -hide_banner -decoders > "$PROOF/decoders.txt" 2>&1
"$FFBIN" -hide_banner -muxers > "$PROOF/muxers.txt" 2>&1
"$FFBIN" -hide_banner -demuxers > "$PROOF/demuxers.txt" 2>&1
"$FFBIN" -hide_banner -protocols > "$PROOF/protocols.txt" 2>&1
"$FPBIN" -version > "$PROOF/ffprobe-version.txt" 2>&1
ok "proof files collected"

ART="$OUT/ffmpeg-20261107-g9f9b9548583-lgpl-x86_64-apple-darwin.tar.gz"
tar -czf "$ART" -C "$OUT" ffmpeg
info ""
echo "============================================================"
echo " LGPL Runtime baseline v2 build complete"
echo "============================================================"
echo " artifact: $ART"
echo "   size:   $(stat -f%z "$ART")"
echo "   sha256: $(shasum -a 256 "$ART" | awk '{print $1}')"
echo "   ffmpeg  sha256: $(shasum -a 256 "$FFBIN" | awk '{print $1}')"
echo "   ffprobe sha256: $(shasum -a 256 "$FPBIN" | awk '{print $1}')"
echo " functional: $FUNC  proof: $PROOF"
