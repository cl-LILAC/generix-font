#!/usr/bin/env bash
set -euo pipefail

# Render a crisp visual specimen PNG from dist/TTF/ using Fontconfig + pango-view.

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
OUT_PNG="${1:-${ROOT_DIR}/assets/specimen.png}"
mkdir -p "$(dirname "${OUT_PNG}")"

if ! command -v pango-view >/dev/null 2>&1; then
  echo "ERROR: pango-view is required to render specimen PNG." >&2
  exit 1
fi

TMPDIR_SPEC="$(mktemp -d "${TMPDIR:-/tmp}/generix-font-spec.XXXXXX")"
trap 'rm -rf "${TMPDIR_SPEC}"' EXIT

cat > "${TMPDIR_SPEC}/fonts.conf" <<EOF
<?xml version="1.0"?>
<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
<fontconfig>
  <dir>${ROOT_DIR}/dist/TTF</dir>
</fontconfig>
EOF

cat > "${TMPDIR_SPEC}/specimen.pango" <<'EOF'
<span font_desc="Generix CADR UI Bold 16" foreground="#f07298">cl-LILAC / generix-font — Generix CADR Typeface Family</span>
<span font_desc="Generix CADR UI Italic 11" foreground="#a992a3">Symbolics Genera × MIT CADR Slab-Serif Revival · Built on Iosevka 34.9.2 (OFL-1.1)</span>

<span font_desc="Generix CADR UI Bold 12" foreground="#f5b942">Generix CADR UI (Quasi-Proportional Slab-Serif · Desktop Chrome, Titles &amp; Handbook)</span>
<span font_desc="Generix CADR UI 11" foreground="#eef1fa">Regular: Generix Super-Workbench — Mission Control · Front Panel · Meta-Run · Handbook</span>
<span font_desc="Generix CADR UI Bold 11" foreground="#eef1fa">Bold:    Generix Super-Workbench — Mission Control · Front Panel · Meta-Run · Handbook</span>
<span font_desc="Generix CADR UI Italic 11" foreground="#d7cce0">Italic:  “A living Common Lisp desktop where every window, widget, and glyph is inspectable.”</span>
<span font_desc="Generix CADR UI Bold Italic 11" foreground="#d7cce0">Bold It:  λ GENERIX · DEV (BSP) · 0 B GC · ● SIDE2: 2 RUN · ✓ FLEET 6/6 · ⟳ SYNC</span>

<span font_desc="Generix CADR Mono Bold 12" foreground="#62d4ff">Generix CADR Mono (576 emu Slab-Serif · Code, REPL, Terminal &amp; Lem)</span>
<span font_desc="Generix CADR Mono 11" foreground="#eef1fa">Regular: (defun λ-route (x y) ;; -&gt; &lt;- &lt;-&gt; =&gt; /= &lt;= &gt;= == != :: ::: - [x]</span>
<span font_desc="Generix CADR Mono Bold 11" foreground="#eef1fa">Bold:      (when (/= x 0) (values (foo::bar x) 'Il1O0 4g '((a b)))))</span>
<span font_desc="Generix CADR Mono Italic 11" foreground="#b8a8c8">Italic:  ;;; Dotted 0 · Curly-tailed λ · Large-contour parens · OpenType calt</span>
<span font_desc="Generix CADR Mono Bold Italic 11" foreground="#69e09b">Bold It: ┌──┬──┐ ▁▂▃▄▅▆▇█ ⣀⣄⣤⣦⣶⣷⣿ ● ○ ✓ ✗ ▸ ▾ ☀ ⟳ ↪ ⌘ ⎋ └──┴──┘</span>
EOF

FONTCONFIG_FILE="${TMPDIR_SPEC}/fonts.conf" pango-view \
  --no-display --background=#100d15 --foreground=#eef1fa --margin=24 --dpi=144 --markup \
  -o "${OUT_PNG}" "${TMPDIR_SPEC}/specimen.pango"

echo "[generix-font] Rendered ${OUT_PNG}"
