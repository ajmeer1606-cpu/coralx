#!/usr/bin/env python3
"""
CoralX brand asset builder.

Generates the CoralX brand kit from editable SVG sources and exports PNGs.

    python3 tools/build_brand.py

Outputs land in ../assets/{logo,icon,splash,palette}/

Brand: premium dark ocean + coral + turquoise.
Tagline: "One Ocean. Ten Islands. One Marketplace."
"""

from pathlib import Path

import cairosvg

ROOT = Path(__file__).resolve().parent.parent
ASSETS = ROOT / "assets"

# --------------------------------------------------------------------------
# CoralX palette
# --------------------------------------------------------------------------
COLORS = {
    "abyss":       "#030E17",
    "deep":        "#06202F",
    "ocean":       "#0A3550",
    "ocean_light": "#11547A",
    "turquoise":   "#16D8C3",
    "aqua":        "#2FE8D4",
    "aqua_light":  "#8FF7E9",
    "coral":       "#FF6A55",
    "coral_light": "#FF9078",
    "coral_deep":  "#F4432E",
    "sand":        "#F4EAD9",
    "mist":        "#9FC4D4",
    "white":       "#FFFFFF",
}

TAGLINE = "One Ocean. Ten Islands. One Marketplace."

# --------------------------------------------------------------------------
# Shared SVG defs
# --------------------------------------------------------------------------
DEFS = f"""
  <defs>
    <radialGradient id="oceanBg" cx="34%" cy="24%" r="95%">
      <stop offset="0%"  stop-color="#0F4A6B"/>
      <stop offset="52%" stop-color="#083049"/>
      <stop offset="100%" stop-color="{COLORS['abyss']}"/>
    </radialGradient>
    <radialGradient id="oceanBgSplash" cx="50%" cy="26%" r="90%">
      <stop offset="0%"  stop-color="#11547A"/>
      <stop offset="45%" stop-color="#083049"/>
      <stop offset="100%" stop-color="{COLORS['abyss']}"/>
    </radialGradient>
    <radialGradient id="glow" cx="50%" cy="48%" r="55%">
      <stop offset="0%"  stop-color="{COLORS['aqua']}" stop-opacity="0.28"/>
      <stop offset="100%" stop-color="{COLORS['aqua']}" stop-opacity="0"/>
    </radialGradient>
    <linearGradient id="waveGrad" x1="0" y1="0" x2="1" y2="0.15">
      <stop offset="0%"   stop-color="#12C9B4"/>
      <stop offset="55%"  stop-color="{COLORS['aqua']}"/>
      <stop offset="100%" stop-color="{COLORS['aqua_light']}"/>
    </linearGradient>
    <linearGradient id="coralGrad" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0%"   stop-color="{COLORS['coral_light']}"/>
      <stop offset="100%" stop-color="{COLORS['coral_deep']}"/>
    </linearGradient>
    <linearGradient id="reefGrad" x1="0" y1="0" x2="1" y2="0.4">
      <stop offset="0%"   stop-color="{COLORS['coral']}"/>
      <stop offset="48%"  stop-color="#FFA07E"/>
      <stop offset="100%" stop-color="{COLORS['aqua']}"/>
    </linearGradient>
  </defs>
"""

# --------------------------------------------------------------------------
# Emblem art (512 x 512 coordinate space, no background tile)
# --------------------------------------------------------------------------
EMBLEM_ART = """
  <!-- coral branch forming an open "C" -->
  <g fill="none" stroke="url(#coralGrad)" stroke-linecap="round">
    <path d="M 252.3 132.5 A 90 90 0 1 0 252.3 291.5" stroke-width="25"/>
    <path d="M 252.3 132.5 L 286 104" stroke-width="14"/>
    <path d="M 252.3 291.5 L 290 320" stroke-width="14"/>
    <path d="M 152.1 143.1 L 124 114" stroke-width="11"/>
    <path d="M 152.1 280.9 L 122 310" stroke-width="11"/>
  </g>

  <!-- turquoise ocean wave -->
  <path d="M 62 356 C 138 288 212 286 280 336 C 336 376 404 378 452 320"
        fill="none" stroke="url(#waveGrad)" stroke-width="26" stroke-linecap="round"/>

  <!-- ten islands riding the wave -->
  <g fill="url(#coralGrad)">
    <circle cx="104" cy="314" r="8"/>
    <circle cx="138" cy="300" r="7"/>
    <circle cx="172" cy="294" r="8"/>
    <circle cx="206" cy="298" r="7"/>
    <circle cx="240" cy="310" r="8"/>
    <circle cx="282" cy="332" r="7"/>
    <circle cx="316" cy="346" r="8"/>
    <circle cx="350" cy="348" r="7"/>
    <circle cx="384" cy="338" r="8"/>
    <circle cx="418" cy="318" r="7"/>
  </g>
"""

OCEAN_TILE = f"""
  <rect x="0" y="0" width="512" height="512" rx="118" fill="url(#oceanBg)"/>
  <rect x="2" y="2" width="508" height="508" rx="116" fill="none"
        stroke="{COLORS['aqua']}" stroke-opacity="0.16" stroke-width="3"/>
  <ellipse cx="256" cy="232" rx="200" ry="185" fill="url(#glow)"/>
"""

WORDMARK_FONT = "Poppins, Montserrat, 'Liberation Sans', 'DejaVu Sans', sans-serif"

# --------------------------------------------------------------------------
# Builders
# --------------------------------------------------------------------------
def svg_mark() -> str:
    return (
        '<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" '
        'viewBox="0 0 512 512">' + DEFS + OCEAN_TILE + EMBLEM_ART + "</svg>"
    )


def svg_logo_lockup() -> str:
    return f"""
<svg xmlns="http://www.w3.org/2000/svg" width="1600" height="620" viewBox="0 0 1600 620">
{DEFS}
  <rect width="1600" height="620" fill="{COLORS['abyss']}"/>
  <g transform="translate(90,60) scale(1.0)">
    {OCEAN_TILE}{EMBLEM_ART}
  </g>
  <text x="700" y="330" font-family="{WORDMARK_FONT}" font-size="150" font-weight="700"
        letter-spacing="2">
    <tspan fill="{COLORS['sand']}">Coral</tspan><tspan fill="url(#reefGrad)">X</tspan>
  </text>
  <text x="706" y="412" font-family="{WORDMARK_FONT}" font-size="34" font-weight="500"
        letter-spacing="7" fill="{COLORS['aqua']}">{TAGLINE.upper()}</text>
  <rect x="706" y="446" width="120" height="6" rx="3" fill="url(#reefGrad)"/>
</svg>
"""


def svg_logo_lockup_dark() -> str:
    """Lockup for light backgrounds (dark text)."""
    return f"""
<svg xmlns="http://www.w3.org/2000/svg" width="1600" height="620" viewBox="0 0 1600 620">
{DEFS}
  <rect width="1600" height="620" fill="{COLORS['sand']}"/>
  <g transform="translate(90,60) scale(1.0)">
    {OCEAN_TILE}{EMBLEM_ART}
  </g>
  <text x="700" y="330" font-family="{WORDMARK_FONT}" font-size="150" font-weight="700"
        letter-spacing="2">
    <tspan fill="{COLORS['deep']}">Coral</tspan><tspan fill="url(#reefGrad)">X</tspan>
  </text>
  <text x="706" y="412" font-family="{WORDMARK_FONT}" font-size="34" font-weight="500"
        letter-spacing="7" fill="{COLORS['ocean_light']}">{TAGLINE.upper()}</text>
  <rect x="706" y="446" width="120" height="6" rx="3" fill="url(#reefGrad)"/>
</svg>
"""


def svg_app_icon() -> str:
    """Full-bleed adaptive-icon style tile (1080x1080)."""
    return f"""
<svg xmlns="http://www.w3.org/2000/svg" width="1080" height="1080" viewBox="0 0 1080 1080">
{DEFS}
  <rect width="1080" height="1080" fill="url(#oceanBg)"/>
  <rect x="6" y="6" width="1068" height="1068" rx="230" fill="none"
        stroke="{COLORS['aqua']}" stroke-opacity="0.20" stroke-width="6"/>
  <ellipse cx="540" cy="480" rx="420" ry="390" fill="url(#glow)"/>
  <g transform="translate(170,120) scale(1.45)">
    {EMBLEM_ART}
  </g>
</svg>
"""


def svg_app_icon_foreground() -> str:
    """Transparent foreground layer for Android adaptive icons (1080x1080)."""
    return f"""
<svg xmlns="http://www.w3.org/2000/svg" width="1080" height="1080" viewBox="0 0 1080 1080">
{DEFS}
  <g transform="translate(170,120) scale(1.45)">
    {EMBLEM_ART}
  </g>
</svg>
"""


def svg_splash() -> str:
    return f"""
<svg xmlns="http://www.w3.org/2000/svg" width="1080" height="1920" viewBox="0 0 1080 1920">
{DEFS}
  <rect width="1080" height="1920" fill="url(#oceanBgSplash)"/>

  <!-- faint reef swell lines -->
  <g fill="none" stroke="{COLORS['aqua']}" stroke-opacity="0.14" stroke-width="4">
    <path d="M -40 1620 C 220 1540 420 1540 620 1600 C 800 1652 960 1652 1120 1590"/>
    <path d="M -40 1700 C 240 1620 460 1620 660 1680 C 840 1732 1000 1732 1120 1670"/>
    <path d="M -40 1780 C 260 1700 480 1700 680 1760 C 860 1812 1020 1812 1120 1750"/>
  </g>

  <!-- emblem -->
  <g transform="translate(190,540) scale(1.35)">
    {EMBLEM_ART}
  </g>

  <!-- wordmark -->
  <text x="540" y="1420" text-anchor="middle" font-family="{WORDMARK_FONT}"
        font-size="170" font-weight="700" letter-spacing="3">
    <tspan fill="{COLORS['sand']}">Coral</tspan><tspan fill="url(#reefGrad)">X</tspan>
  </text>

  <rect x="470" y="1470" width="140" height="7" rx="3.5" fill="url(#reefGrad)"/>

  <text x="540" y="1560" text-anchor="middle" font-family="{WORDMARK_FONT}"
        font-size="38" font-weight="500" letter-spacing="9" fill="{COLORS['aqua']}">
    {TAGLINE.upper()}
  </text>
</svg>
"""


def svg_palette() -> str:
    swatches = [
        ("Abyss", COLORS["abyss"], COLORS["sand"], COLORS["mist"]),
        ("Deep Ocean", COLORS["deep"], COLORS["sand"], COLORS["mist"]),
        ("Ocean", COLORS["ocean"], COLORS["sand"], COLORS["mist"]),
        ("Ocean Light", COLORS["ocean_light"], COLORS["sand"], COLORS["abyss"]),
        ("Turquoise", COLORS["turquoise"], COLORS["abyss"], COLORS["deep"]),
        ("Aqua", COLORS["aqua"], COLORS["abyss"], COLORS["deep"]),
        ("Coral", COLORS["coral"], COLORS["abyss"], COLORS["deep"]),
        ("Coral Light", COLORS["coral_light"], COLORS["abyss"], COLORS["deep"]),
        ("Coral Deep", COLORS["coral_deep"], COLORS["sand"], COLORS["abyss"]),
        ("Sand", COLORS["sand"], COLORS["deep"], COLORS["ocean"]),
        ("Mist", COLORS["mist"], COLORS["abyss"], COLORS["deep"]),
        ("White", COLORS["white"], COLORS["deep"], COLORS["ocean"]),
    ]
    cards = []
    for i, (name, hexv, fg, sub) in enumerate(swatches):
        col, row = i % 4, i // 4
        x = 60 + col * 380
        y = 210 + row * 250
        cards.append(f"""
  <rect x="{x}" y="{y}" width="340" height="180" rx="18" fill="{hexv}"/>
  <text x="{x}" y="{y + 236}" font-family="{WORDMARK_FONT}" font-size="30"
        font-weight="600" fill="{fg}">{name}</text>
  <text x="{x}" y="{y + 272}" font-family="'DejaVu Sans Mono', monospace"
        font-size="26" fill="{sub}">{hexv}</text>""")

    return f"""
<svg xmlns="http://www.w3.org/2000/svg" width="1600" height="1240" viewBox="0 0 1600 1240">
{DEFS}
  <rect width="1600" height="1240" fill="{COLORS['abyss']}"/>
  <text x="60" y="120" font-family="{WORDMARK_FONT}" font-size="56" font-weight="700"
        fill="{COLORS['sand']}">CoralX <tspan fill="{COLORS['aqua']}">/ Color Palette</tspan></text>
  <text x="62" y="168" font-family="{WORDMARK_FONT}" font-size="26"
        fill="{COLORS['mist']}">Premium dark ocean · coral · turquoise</text>
  {''.join(cards)}
  <rect x="60" y="1030" width="550" height="130" rx="18" fill="url(#reefGrad)"/>
  <text x="84" y="1088" font-family="{WORDMARK_FONT}" font-size="28" font-weight="600"
        fill="{COLORS['abyss']}">Reef Gradient</text>
  <text x="84" y="1124" font-family="'DejaVu Sans Mono', monospace" font-size="22"
        fill="{COLORS['deep']}">#FF6A55 → #FFA07E → #2FE8D4</text>
  <rect x="640" y="1030" width="550" height="130" rx="18" fill="url(#oceanBg)"/>
  <text x="664" y="1088" font-family="{WORDMARK_FONT}" font-size="28" font-weight="600"
        fill="{COLORS['sand']}">Ocean Gradient</text>
  <text x="664" y="1124" font-family="'DejaVu Sans Mono', monospace" font-size="22"
        fill="{COLORS['mist']}">#11547A → #083049 → #030E17</text>
</svg>
"""


# --------------------------------------------------------------------------
# Export
# --------------------------------------------------------------------------
JOBS = [
    ("logo/mark.svg",        svg_mark,                [("logo/mark.png", 512, 512)]),
    ("logo/logo-lockup.svg", svg_logo_lockup,         [("logo/logo-lockup.png", 1600, 620)]),
    ("logo/logo-lockup-light.svg", svg_logo_lockup_dark, [("logo/logo-lockup-light.png", 1600, 620)]),
    ("icon/app-icon.svg",    svg_app_icon,            [("icon/app-icon.png", 1080, 1080),
                                                       ("icon/app-icon-192.png", 192, 192)]),
    ("icon/app-icon-foreground.svg", svg_app_icon_foreground,
     [("icon/app-icon-foreground.png", 1080, 1080)]),
    ("splash/splash.svg",    svg_splash,              [("splash/splash.png", 1080, 1920)]),
    ("palette/color-palette.svg", svg_palette,        [("palette/color-palette.png", 1600, 1240)]),
]


def main() -> None:
    for rel, builder, exports in JOBS:
        svg_path = ASSETS / rel
        svg_path.parent.mkdir(parents=True, exist_ok=True)
        svg_path.write_text(builder().strip() + "\n", encoding="utf-8")
        for out_rel, w, h in exports:
            out_path = ASSETS / out_rel
            out_path.parent.mkdir(parents=True, exist_ok=True)
            cairosvg.svg2png(
                bytestring=svg_path.read_bytes(),
                write_to=str(out_path),
                output_width=w,
                output_height=h,
                background_color=None,
            )
        print(f"built {rel}")


if __name__ == "__main__":
    main()
