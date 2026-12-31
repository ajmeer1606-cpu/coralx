# CoralX Brand Guidelines

**One Ocean. Ten Islands. One Marketplace.**

CoralX is a premium ocean marketplace identity built around deep-water blues, living coral and luminous turquoise. The brand should feel calm, modern, trustworthy and unmistakably coastal — never cluttered or novelty-driven.

---

## 1. Brand idea

CoralX connects island communities, products and buyers across one shared ocean. The identity translates that idea into a compact visual story:

- **The coral “C” in the emblem** stands for CoralX and the living reef.
- **The turquoise wave** represents the ocean that connects every island.
- **The ten coral dots** represent the ten islands.
- **The wordmark X** uses the CoralX gradient to signal exchange, connection and marketplace activity.

## 2. Name and tagline

| Item | Canonical form |
|---|---|
| Application / brand name | **CoralX** |
| Project folder | `coralx` |
| Android package | `com.coralx.app` |
| Firebase project ID | `coralx-lakshadweep` |
| Tagline | **One Ocean. Ten Islands. One Marketplace.** |
| Tagline display form | ONE OCEAN. TEN ISLANDS. ONE MARKETPLACE. |

Use **CoralX** with a capital C and capital X. Do not use “Coral X”, “CORALX” as the normal wordmark, or legacy “MarketX” references in user-facing material.

## 3. Logo system

### 3.1 Primary lockup

Use `assets/logo/coralx-logo-ai.png` when a finished raster lockup is required. Use the vector lockups when an editable source, crisp scaling or a light background is needed:

- `assets/logo/logo-lockup.svg` — dark-background lockup.
- `assets/logo/logo-lockup-light.svg` — light-background lockup.
- `assets/logo/mark.svg` — emblem only.
- `assets/logo/mark.png` — emblem raster at 512 × 512.

### 3.2 Wordmark colour logic

- **Coral** is normally Sand `#F4EAD9` on dark backgrounds, or Abyss `#030E17` on light backgrounds.
- **X** carries the Reef Gradient on the primary lockup.
- The tagline is set in small, widely tracked capitals.
- A short Reef Gradient rule may separate the wordmark from the tagline where the supplied lockup includes it.

### 3.3 Clear space and minimum size

- Keep clear space around the lockup equal to at least the height of the capital **C** in the wordmark on every side.
- Do not place text, icons, imagery edges or interface controls inside that clear space.
- Recommended minimum printed lockup width: **32 mm**.
- Recommended minimum digital lockup width: **120 px**.
- Recommended minimum emblem size: **24 px**.

### 3.4 Logo misuse

Do not:

- stretch, condense, rotate or outline the logo;
- change the gradient direction or introduce unrelated colours;
- add shadows, bevels, glows or other decorative effects to the vector logo;
- rearrange the emblem, wordmark and tagline;
- place the dark lockup on a busy or low-contrast photograph;
- use the splash-screen artwork as a general-purpose logo.

## 4. App icon

The selected master icon is:

- `assets/icon/coralx-app-icon-ai.png` — 2048 × 2048.

Production derivatives:

- `assets/icon/coralx-app-icon-1080.png` — 1080 × 1080.
- `assets/icon/coralx-app-icon-512.png` — 512 × 512.
- `assets/icon/coralx-app-icon-192.png` — 192 × 192.
- `assets/icon/coralx-app-icon-1080.webp` — WebP version.

For Android adaptive icons, prefer the transparent vector foreground:

- `assets/icon/app-icon-foreground.svg`
- `assets/icon/app-icon-foreground.png` — 1080 × 1080.

Use Abyss `#030E17` or the Ocean Gradient as the adaptive-icon background. Keep important emblem detail inside the central safe zone because launchers apply circular, squircle and other masks.

## 5. Splash screen

The selected master artwork is:

- `assets/splash/coralx-splash-ai.png` — 2048 × 2048 source artwork.

Production exports:

- `assets/splash/coralx-splash-1080x1920.png`
- `assets/splash/coralx-splash-1080x1920.webp`
- `assets/splash/coralx-splash-1080x1920.jpg`
- `assets/splash/splash.svg`
- `assets/splash/splash.png`

Portrait exports are **1080 × 1920 (9:16)**. Keep the emblem, wordmark and tagline in the central safe area so device crops, status bars and gesture areas do not obscure them. On Android 12+, the native splash treatment should generally use the app icon on an Abyss background rather than stretching a full-bleed image unexpectedly.

## 6. Colour palette

### 6.1 Core palette

| Name | Hex | Primary role |
|---|---:|---|
| Abyss | `#030E17` | Main background |
| Deep Ocean | `#06202F` | Cards and primary surfaces |
| Ocean | `#0A3550` | Elevated surfaces |
| Ocean Light | `#11547A` | Borders and subtle strokes on dark |
| Turquoise | `#16D8C3` | Primary accent and actions |
| Aqua | `#2FE8D4` | Highlights and gradient transitions |
| Aqua Light | `#8FF7E9` | Gradient end and glow |
| Coral | `#FF6A55` | Secondary brand accent |
| Coral Light | `#FF9078` | Coral highlight |
| Coral Deep | `#F4432E` | Pressed/deeper coral states |
| Sand | `#F4EAD9` | Primary text on dark |
| Mist | `#9FC4D4` | Secondary text on dark |
| White | `#FFFFFF` | Emphasis and light-theme text |

### 6.2 Brand gradients

| Gradient | Stops | Use |
|---|---|---|
| Reef Gradient | `#FF6A55 → #FFA07E → #2FE8D4` | The X, rules, island dots and premium brand moments |
| Ocean Gradient | `#11547A → #083049 → #030E17` | Full-screen and section backgrounds |
| Wave Gradient | `#12C9B4 → #2FE8D4 → #8FF7E9` | Wave and luminous accents |

### 6.3 Contrast guidance

Verified WCAG contrast ratios against Abyss include:

- Sand on Abyss: **16.33:1**
- Mist on Abyss: **10.49:1**
- Turquoise on Abyss: **10.79:1**
- Coral on Abyss: **6.90:1**

Turquoise and coral are strong accents on Abyss, but white text on Turquoise or Coral has low contrast. Prefer Abyss text on Turquoise/Coral buttons. On white backgrounds, Turquoise is not suitable for normal body text; use Abyss or Deep Ocean for text and reserve Turquoise for large graphical accents or carefully tested large text.

## 7. Typography

Recommended type system:

- **Display / wordmark pairing:** Poppins or Montserrat.
- **Interface and body:** Inter.
- **Fallbacks:** Montserrat, Poppins, Liberation Sans, DejaVu Sans, system sans-serif — in an order appropriate to the platform.

Typography rules:

- Use Sentence case for interface copy.
- Set the tagline in uppercase with generous letter spacing.
- Avoid condensed, handwritten, decorative or novelty fonts in brand materials.
- Maintain strong hierarchy through size and weight rather than frequent colour changes.
- Do not use coral or turquoise for long paragraphs of body text.

## 8. Visual language

Preferred imagery and interface treatment:

- deep-ocean backgrounds with gentle radial light;
- restrained aqua and coral accents;
- thin wave lines and island-dot motifs used sparingly;
- generous negative space;
- crisp geometric shapes and rounded, calm surfaces;
- premium fintech/marketplace polish without visual noise.

Avoid:

- bright tropical clip-art;
- stock-photo collages;
- excessive gradients behind body copy;
- saturated rainbow palettes;
- literal fish, palm-tree or tourist clichés in the logo system;
- placing the emblem over faces, products or detailed photography.

## 9. Voice and copy

CoralX should sound:

- welcoming and island-rooted;
- clear and commerce-ready;
- premium but not distant;
- precise about products, sellers, delivery and provenance.

Preferred brand phrases include:

- “One Ocean. Ten Islands. One Marketplace.”
- “From reef to region.”
- “Island products, connected.”

Avoid legacy MarketX positioning, generic discount-marketplace language and unverified claims about coverage, delivery or seller status.

## 10. Accessibility

- Meet WCAG AA contrast for text and essential interface components.
- Do not communicate meaning by colour alone.
- Provide text alternatives for logo images where they convey essential information.
- Keep touch targets comfortably sized; brand decoration must never reduce usability.
- Test both dark and light themes if a light theme is introduced.

## 11. Source files and regeneration

Vector assets are generated by:

```text
tools/build_brand.py
```

Install the renderer dependency and rerun it after palette or geometry changes:

```bash
python3 tools/build_brand.py
```

The selected AI raster artwork is preserved separately from the vector system so the two production paths do not overwrite one another.
