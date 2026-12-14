# generix-font — Generix CADR Typeface Family

The bespoke workstation typeface family for **[LILAC](https://github.com/cl-LILAC) / [Generix](https://github.com/cl-LILAC/generix)**, built with [Iosevka's](https://github.com/be5invis/Iosevka) parametric font engine (`v34.9.2`) and `ttfautohint` hinting.

![Generix CADR Typeface Specimen](assets/specimen.png)

## Design Direction

Inspired by the crisp, tactile slab-serif typography of **Symbolics Genera** and the **MIT CADR Lisp Machine**, tuned for modern HiDPI and low-DPI Linux desktops:

| Family | Role | Pitch / Style | Weights & Slopes |
| --- | --- | --- | --- |
| **`Generix CADR Mono`** | Code, REPL, Terminal, Lem, Super-Workbench Editor | 576 emu fixed-width slab-serif with OpenType `calt` Lisp/code ligatures | Regular, Bold, Italic, BoldItalic |
| **`Generix CADR UI`** | Window titles, Front Panel, Top Bar, Meta-Run, Generix Handbook | Quasi-proportional (Etoile) slab-serif, ligatures off | Regular, Bold, Italic, BoldItalic |

### Key Typographic Features
- **Lisp-first disambiguation:** dotted `0`, base-serif `1`, double-storey `a` and `g`, `large-contour` parentheses `((...))` that stay legible in deep S-expressions, and a distinctive `curly-tailed-turn` lowercase `λ`.
- **Common Lisp & programming ligatures (`Generix CADR Mono`):** `->`, `<-`, `<->`, `=>`, `/=` (`≠`), `<=`, `>=`, `==`, `!=`, `::`, `:::`, `;;`, markdown checkboxes `- [ ]` / `- [x]`.
- **Complete Generix desktop glyph coverage:** Basic Latin, Latin-1/Extended-A, Greek (`λ Δ Σ Ω`), Arrows & Supplemental Arrows (`→ ← ↪ ⟳`), Math Operators (`≠ ≤ ≥ ∞`), Misc Technical (`⌘ ⎋`), Box Drawing, Block Elements & Geometric Shapes (`● ○ ▸ ▾ ▁..█`), Misc Symbols & Dingbats (`☀ ✓ ✗ ★`), Braille sparklines, and Powerline glyphs.

## Quick Install

Pre-built hinted `.ttf` and `.woff2` files live in [`dist/TTF/`](dist/TTF/) and [`dist/WOFF2/`](dist/WOFF2/):

```bash
make install          # installs into ~/.local/share/fonts/generix-font/ and runs fc-cache
```

Once installed, **Generix** automatically prefers `Generix CADR Mono` and `Generix CADR UI` over system fallbacks.

### Using in Lem (SDL2)

Add to `~/.lem/init.lisp` (or evaluate live):

```lisp
#+lem-sdl2
(lem-sdl2/display:change-font
 (lem-sdl2/display:current-display)
 (lem-sdl2/font:make-font-config
  :latin-normal-file (merge-pathnames ".local/share/fonts/generix-font/GenerixCADRMono-Regular.ttf" (user-homedir-pathname))
  :latin-bold-file   (merge-pathnames ".local/share/fonts/generix-font/GenerixCADRMono-Bold.ttf"    (user-homedir-pathname))
  :size 15))
```

## Reproducible Build

To tweak glyph variants in [`private-build-plans.toml`](private-build-plans.toml) and recompile all 8 hinted `.ttf` + 8 `.woff2` files inside Podman:

```bash
make build
make specimen
make install
```

## License

Released under the [SIL Open Font License 1.1](LICENSE), matching upstream Iosevka.
