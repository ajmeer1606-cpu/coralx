# CoralX Asset Manifest

This manifest inventories the production assets in the CoralX brand kit. SVG files are editable vector masters. PNG/WebP/JPG files are ready-to-use exports.

## Logo

| File | Type | Dimensions | Use |
|---|---|---:|---|
| `assets/logo/coralx-logo-ai.png` | PNG | 2912 × 1440 | Selected master raster lockup |
| `assets/logo/coralx-logo-1600.png` | PNG | 1600 × 791 | Web, presentations and documents |
| `assets/logo/coralx-logo-800.png` | PNG | 800 × 396 | Thumbnails, email and smaller placements |
| `assets/logo/coralx-logo-1600.webp` | WebP | 1600 × 791 | Lightweight web delivery |
| `assets/logo/logo-lockup.svg` | SVG | Vector | Editable dark-background lockup |
| `assets/logo/logo-lockup-light.svg` | SVG | Vector | Editable light-background lockup |
| `assets/logo/logo-lockup.png` | PNG | 1600 × 620 | Dark-background raster lockup |
| `assets/logo/logo-lockup-light.png` | PNG | 1600 × 620 | Light-background raster lockup |
| `assets/logo/mark.svg` | SVG | Vector | Editable emblem only |
| `assets/logo/mark.png` | PNG | 512 × 512 | Emblem raster |

## App icon

| File | Type | Dimensions | Use |
|---|---|---:|---|
| `assets/icon/coralx-app-icon-ai.png` | PNG | 2048 × 2048 | Selected master app icon |
| `assets/icon/coralx-app-icon-1080.png` | PNG | 1080 × 1080 | Launcher/app-store production icon |
| `assets/icon/coralx-app-icon-512.png` | PNG | 512 × 512 | Store listing and general use |
| `assets/icon/coralx-app-icon-192.png` | PNG | 192 × 192 | Small launcher/PWA use |
| `assets/icon/coralx-app-icon-1080.webp` | WebP | 1080 × 1080 | Web delivery |
| `assets/icon/app-icon.svg` | SVG | Vector | Editable vector icon tile |
| `assets/icon/app-icon-foreground.svg` | SVG | Vector | Android adaptive-icon foreground |
| `assets/icon/app-icon-foreground.png` | PNG | 1080 × 1080 | Adaptive-icon foreground raster |
| `assets/icon/app-icon.png` | PNG | 1080 × 1080 | Vector-derived icon export |
| `assets/icon/app-icon-192.png` | PNG | 192 × 192 | Vector-derived small icon |

## Splash screen

| File | Type | Dimensions | Use |
|---|---|---:|---|
| `assets/splash/coralx-splash-ai.png` | PNG | 2048 × 2048 | Selected master splash artwork |
| `assets/splash/coralx-splash-1080x1920.png` | PNG | 1080 × 1920 | Portrait phone splash, lossless |
| `assets/splash/coralx-splash-1080x1920.webp` | WebP | 1080 × 1920 | Portrait phone splash, lightweight |
| `assets/splash/coralx-splash-1080x1920.jpg` | JPEG | 1080 × 1920 | Portrait phone splash compatibility export |
| `assets/splash/splash.svg` | SVG | Vector | Editable vector splash |
| `assets/splash/splash.png` | PNG | 1080 × 1920 | Vector-derived splash export |

## Colour palette

| File | Type | Dimensions | Use |
|---|---|---:|---|
| `assets/palette/color-palette.svg` | SVG | Vector | Editable palette sheet |
| `assets/palette/color-palette.png` | PNG | 1600 × 1240 | Palette reference/export |

## Alternate candidates

The following are the unselected AI-generated candidates retained for reference. They are not the primary production files.

| File | Dimensions |
|---|---:|
| `assets/alternates/coralx-logo-ai-11r811c-1.png` | 3136 × 1344 |
| `assets/alternates/coralx-app-icon-ai-g5tm32-2.png` | 1024 × 1024 |
| `assets/alternates/coralx-splash-ai-12srnwo-1.png` | 1584 × 2816 |

## Selection record

| Asset | Selected candidate |
|---|---|
| Logo | Option 2 — `coralx-logo-ai.png` |
| App icon | Option 1 — `coralx-app-icon-ai.png` |
| Splash screen | Option 2 — `coralx-splash-ai.png` |

## Vector source

| File | Purpose |
|---|---|
| `tools/build_brand.py` | Generates the SVG masters and vector-derived PNG exports |

Run `python3 tools/build_brand.py` from the `coralx/` folder after installing Cairosvg. The script defines the palette and vector geometry used by the editable asset family.
