# Material 3 Expressive UI Architecture (`Slint 1.19`)

R3X builds natively on `Slint 1.19` + `material-1.1.0` (`@material`) with an additive Expressive layer in `ui/`. No HTML/WebView wrappers are used.

## Design Tokens (`ui/tokens/`)

- **`R3xPalette`:** Graphite dark (`#141317`–`#353438`), warm light (`#FCF8FD`–`#E4E0E5`), pure `#000000` AMOLED surface, silver-lavender primary (`#CAC3DC` dark / `#4A4459` light), semantic `success`, `warning`, `download`, and `upload` roles, plus accessible custom accent contrast (`on_primary` luminance computation, e.g. `#7C4DFF`) synced into `MaterialPalette.schemes`.
- **`R3xI18n` (`src/i18n.rs`, `resources/i18n/*.json`):** Key-based localization defaulting to `en.json` with built-in parity-tested overlays for `ru.json`, `uk.json`, `be.json`, and `kk.json`, OS locale auto-detection (`sys-locale`), user JSON overrides under `<data_dir>/locales/<code>.json`, and reactive Slint `R3xI18n.t(key)` updates.
- **`R3xMetrics`:** Strict `4px` spacing grid, Expressive outer radii (`20px–32px`), tight inner adjoining radii (`8px`), `1024px` adaptive breakpoint (Desktop navigation rail/drawer vs Mobile bottom bar + `← Back` subscreen headers without redundant hamburgers), IME-aware modal lift (`ime_bottom`), and `reduced_motion` support.
- **`R3xTypography`:** Full Material 3 Expressive scale (`Roboto Flex`, `Roboto`, `Roboto Mono`).

## Custom Expressive Components (`ui/components/`)

- `ConnectionHeroButton`: Morphs between a `32px` squircle (Disconnected), spinning progress ring (Busy), and the 12-lobe organic scalloped SVG path (Connected).
- `ConnectedSegmentedGroup` & `ConnectedGroupButton`: `4px`-gapped button groups with `9999px` outer pill ends and `8px` inner corners.
- `StackedListItem`: Position-aware grouped cards (`28px` outer / `8px` inner radii).
- `TrafficAreaChart`: Real DPI-independent Slint `Path` charts displaying empty well states when disconnected.
