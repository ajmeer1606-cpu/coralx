# CoralX — Brand Kit

> **One Ocean. Ten Islands. One Marketplace.**

CoralX is an ocean-marketplace brand built on a premium **dark ocean, coral and
turquoise** visual identity. This repository is the complete brand kit: logo,
app icon, splash screen, colour palette and implementation documentation.

---

## 1. Inspection note (important)

The original request was to *rebrand an existing MarketX project* to CoralX.
The workspace was inspected first, as requested:

| Check | Result |
|---|---|
| `/home/user` workspace contents | Empty |
| Project manifests (`pubspec.yaml`, `package.json`, `AndroidManifest.xml`, `build.gradle*`) | Not found |
| Archives (`*.zip`, `*.tar.gz`, `*.tgz`) | Not found |
| Any path matching `*marketx*` / `*market-x*` / `*market_x*` | Not found |
| Connected apps (source of the project) | None connected |

**Conclusion: no MarketX project exists in the workspace.** There was no working
code to preserve, so nothing was deleted or overwritten. With approval, this kit
was generated as a **new CoralX brand system** ("branding assets only" — no app
scaffold), following the exact specifications supplied:

| Specification | Value |
|---|---|
| Application name | **CoralX** |
| Project folder | **`coralx/`** |
| Android package name | **`com.coralx.app`** |
| Firebase project ID | **`coralx-lakshadweep`** |
| Tagline | **One Ocean. Ten Islands. One Marketplace.** |
| Visual identity | Premium dark ocean · coral · turquoise |

When the MarketX source becomes available, `config/branding-spec.md` contains the
complete **MarketX → CoralX replacement map** and implementation checklist.

---

## 2. Brand at a glance

| Token | Value |
|---|---|
| Wordmark | **CoralX** — "Coral" in Sand `#F4EAD9`, "X" in the Reef Gradient |
| Emblem | Coral branch forming an open "C", cradling a turquoise wave, ten coral island dots |
| Tagline | ONE OCEAN. TEN ISLANDS. ONE MARKETPLACE. |
| Primary background | Abyss `#030E17` |
| Primary accent | Turquoise `#16D8C3` |
| Secondary accent | Coral `#FF6A55` |
| Type (recommended) | Poppins / Montserrat (display), Inter (UI) |

### Colour palette

| Name | Hex | Role |
|---|---|---|
| Abyss | `#030E17` | Primary background |
| Deep Ocean | `#06202F` | Surface / card background |
| Ocean | `#0A3550` | Elevated surface |
| Ocean Light | `#11547A` | Border / stroke on dark |
| Turquoise | `#16D8C3` | Primary accent, primary actions |
| Aqua | `#2FE8D4` | Highlight, gradients |
| Aqua Light | `#8FF7E9` | Gradient end, glow |
| Coral | `#FF6A55` | Secondary accent |
| Coral Light | `#FF9078` | Coral highlight |
| Coral Deep | `#F4432E` | Coral shadow / pressed |
| Sand | `#F4EAD9` | Primary text on dark |
| Mist | `#9FC4D4` | Secondary text on dark |
| White | `#FFFFFF` | Emphasis text |

**Gradients**

- **Reef Gradient** — `#FF6A55 → #FFA07E → #2FE8D4` (brand moments, the "X", dividers)
- **Ocean Gradient** — `#11547A → #083049 → #030E17` (page/screen backgrounds, radial)

Full specification: [`docs/brand-guidelines.md`](docs/brand-guidelines.md) ·
Palette sheet: [`assets/palette/color-palette.png`](assets/palette/color-palette.png)

---

## 3. Deliverables

```
coralx/
├── README.md                     ← this file
├── assets/
│   ├── logo/
│   │   ├── coralx-logo-ai.png        2912×1440  master lockup (selected)
│   │   ├── coralx-logo-1600.png      1600×791   display / web
│   │   ├── coralx-logo-800.png       800×396    thumbnail / email
│   │   ├── coralx-logo-1600.webp     WebP, q92
│   │   ├── logo-lockup.svg           editable vector lockup (dark)
│   │   ├── logo-lockup-light.svg     editable vector lockup (light)
│   │   ├── logo-lockup.png           1600×620
│   │   ├── logo-lockup-light.png     1600×620
│   │   ├── mark.svg                  editable vector emblem only
│   │   └── mark.png                  512×512
│   ├── icon/
│   │   ├── coralx-app-icon-ai.png    2048×2048  master (selected)
│   │   ├── coralx-app-icon-1080.png  1080×1080  xxxhdpi launcher
│   │   ├── coralx-app-icon-512.png   512×512    Play Store / mdpi
│   │   ├── coralx-app-icon-192.png   192×192    launcher small
│   │   ├── coralx-app-icon-1080.webp WebP, q92
│   │   ├── app-icon.svg              vector tile (dark, for adaptive icons)
│   │   ├── app-icon-foreground.svg   transparent foreground layer
│   │   ├── app-icon-foreground.png   1080×1080
│   │   └── app-icon-192.png          192×192
│   ├── splash/
│   │   ├── coralx-splash-ai.png      2048×2048  master artwork (selected)
│   │   ├── coralx-splash-1080x1920.png  1080×1920  9:16 phone
│   │   ├── coralx-splash-1080x1920.webp WebP, q90
│   │   ├── coralx-splash-1080x1920.jpg  JPEG, q90
│   │   ├── splash.svg                editable vector splash 1080×1920
│   │   └── splash.png                1080×1920
│   ├── palette/
│   │   ├── color-palette.svg         editable vector sheet
│   │   └── color-palette.png         1600×1240
│   └── alternates/                   the unchosen AI candidates
├── docs/
│   ├── brand-guidelines.md          full brand system
│   └── asset-manifest.md            file inventory & usage
├── config/
│   ├── branding-spec.md             app config, package, Firebase, checklist
│   └── coralx-brand.json            machine-readable brand/configuration values
└── tools/
    └── build_brand.py               regenerates all vector assets + PNGs
```

The raster logo, icon and splash are AI-generated artwork (two candidates were
produced for each; the selections were **logo — option 2**, **icon — option 1**,
**splash — option 2**). The SVG assets are hand-built vector sources for precise,
editable reuse.

---

## 4. Rebuild the vector assets

```bash
cd coralx
python3 tools/build_brand.py     # needs: pip install cairosvg
```

This regenerates every `.svg` in `assets/` and re-exports the PNG derivatives
from `tools/build_brand.py`. Edit the palette constants or geometry at the top of
that file and re-run — the whole vector kit updates consistently.

---

## 5. Documentation

| Document | Contents |
|---|---|
| [`docs/brand-guidelines.md`](docs/brand-guidelines.md) | Identity, emblem meaning, colour, typography, logo & icon usage rules, splash layout, voice, do/don't |
| [`docs/asset-manifest.md`](docs/asset-manifest.md) | Per-file inventory with exact sizes and where each asset is used |
| [`config/branding-spec.md`](config/branding-spec.md) | Application name, package name, Firebase project ID, MarketX → CoralX replacement map, Android implementation checklist |

---

## 6. Quick implementation

```xml
<!-- res/values/strings.xml -->
<string name="app_name">CoralX</string>

<!-- res/values/colors.xml -->
<color name="abyss">#030E17</color>
<color name="turquoise">#16D8C3</color>
<color name="coral">#FF6A55</color>
```

```groovy
// android/app/build.gradle
applicationId "com.coralx.app"
```

Firebase project ID: `coralx-lakshadweep`

See [`config/branding-spec.md`](config/branding-spec.md) for the full checklist.

## 7. CoralX Flutter app

A Firebase-ready marketplace app is scaffolded in [`app/`](app/README.md):
branded splash, home/shop/product screens, basket + checkout, Firebase
Auth/Firestore wiring for **`coralx-lakshadweep`** (with a fully working local
demo mode). Run `flutter create --platforms=android,ios,web --project-name coralx .`
inside `app/` once, then `flutter pub get && flutter run`.

---

*Generated 2026-12-31 · CoralX brand kit · "One Ocean. Ten Islands. One Marketplace."*
