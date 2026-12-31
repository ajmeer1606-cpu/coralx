# CoralX Branding Specification

## 1. Canonical configuration

| Setting | CoralX value |
|---|---|
| Application display name | `CoralX` |
| Project folder | `coralx` |
| Android application ID / package | `com.coralx.app` |
| Firebase project ID | `coralx-lakshadweep` |
| Tagline | `One Ocean. Ten Islands. One Marketplace.` |
| Primary background | `#030E17` |
| Primary accent | `#16D8C3` |
| Secondary accent | `#FF6A55` |
| Primary text on dark | `#F4EAD9` |
| Secondary text on dark | `#9FC4D4` |

A machine-readable version is provided in `config/coralx-brand.json`.

## 2. Important implementation notes

- `com.coralx.app` is the intended Android application ID. Changing an application ID after release creates a different Android app identity, so confirm it before production release.
- `coralx-lakshadweep` is the suggested Firebase project ID from the brief. Firebase project IDs can only be assigned when the corresponding Firebase project is created/registered; existing projects cannot simply be renamed to a new ID in all circumstances.
- Do not invent Firebase API keys, app IDs, sender IDs or configuration values. Copy them from the registered Firebase project into the platform configuration files.
- There was no existing MarketX source project in the workspace when this kit was created. If the source is supplied later, apply this specification by targeted replacement while preserving existing functionality.

## 3. MarketX → CoralX replacement map

| Legacy / old value | CoralX replacement |
|---|---|
| MarketX | CoralX |
| MARKETX | CORALX, only where uppercase branding or a constant is required |
| marketx | coralx, only where a lowercase slug is required |
| Market-X / Market_X / market-x / market_x | CoralX / coralx according to platform convention |
| `com.marketx.app` or equivalent legacy package | `com.coralx.app` |
| Legacy Firebase project ID | `coralx-lakshadweep` in new project configuration |
| Old logo files | Files in `assets/logo/` |
| Old launcher icon | Files in `assets/icon/` |
| Old splash image | Files in `assets/splash/` |
| Old brand colours | Palette in `docs/brand-guidelines.md` and `config/coralx-brand.json` |

Do not blindly rename programming identifiers, database fields, API routes or analytics keys merely because they contain “market”. Rename public brand/package/folder references and user-facing strings; preserve internal behaviour and data compatibility unless a migration is deliberately planned.

## 4. Android implementation checklist

### Strings and manifest

- Set the app label to **CoralX**.
- Replace the old app name in `strings.xml` and any platform launcher labels.
- Set the splash/window background to Abyss `#030E17` where a native background colour is used.
- Ensure notification icons and monochrome launcher assets, if present, use the CoralX emblem.

### Gradle

```gradle
android {
    namespace "com.coralx.app"

    defaultConfig {
        applicationId "com.coralx.app"
    }
}
```

Only include `namespace` where the project’s Android Gradle setup supports or requires it.

### Colours

Recommended `res/values/colors.xml` entries:

```xml
<color name="coralx_abyss">#030E17</color>
<color name="coralx_deep_ocean">#06202F</color>
<color name="coralx_ocean">#0A3550</color>
<color name="coralx_ocean_light">#11547A</color>
<color name="coralx_turquoise">#16D8C3</color>
<color name="coralx_aqua">#2FE8D4</color>
<color name="coralx_aqua_light">#8FF7E9</color>
<color name="coralx_coral">#FF6A55</color>
<color name="coralx_coral_light">#FF9078</color>
<color name="coralx_coral_deep">#F4432E</color>
<color name="coralx_sand">#F4EAD9</color>
<color name="coralx_mist">#9FC4D4</color>
<color name="coralx_white">#FFFFFF</color>
```

### Icons

- Use `assets/icon/coralx-app-icon-1080.png` as the principal store/launcher master where a single full-bleed icon is required.
- For Android adaptive icons, use `assets/icon/app-icon-foreground.png` or the SVG foreground with an Abyss/Ocean background.
- Generate density-specific launcher resources from the master rather than manually distorting individual files.
- Verify the icon under circular, squircle, rounded-square and teardrop masks.

### Splash screen

- Use `assets/splash/coralx-splash-1080x1920.png` or `.webp` for a full-screen portrait splash where the platform implementation requires one.
- For Android 12+ native splash screens, prefer the CoralX icon over Abyss `#030E17` and follow platform safe-area guidance.
- Confirm the artwork on tall, standard and small displays without cropping the wordmark or tagline.

## 5. Flutter implementation checklist, if the source is Flutter

If a Flutter MarketX project is later supplied:

- Rename the project folder to `coralx`.
- Update `pubspec.yaml` `name`, description and any title metadata.
- Update Android `applicationId` to `com.coralx.app`.
- Update iOS display name and bundle identifier only after confirming the intended production identifier.
- Update web `index.html` title/meta and `manifest.json` names/icons.
- Replace splash and launcher assets generated by the project’s chosen tools.
- Update README, store listing copy, Firebase configuration and documentation references.
- Search case-insensitively for `marketx`, `market-x` and `market_x` before final QA.

## 6. Firebase checklist

For a new Firebase project registration:

1. Create or select the Firebase project with ID `coralx-lakshadweep`, if available.
2. Register the Android app with package name `com.coralx.app`.
3. Download and place the generated `google-services.json` in the Android app module.
4. Register other platforms separately as needed.
5. Update FlutterFire/Firebase configuration using the values generated by Firebase; do not hand-invent credentials.
6. Rebuild and confirm analytics/crash reporting and the required Firebase services initialise under the CoralX identity.

## 7. Documentation and store checklist

Update the following wherever a source project is introduced:

- README title, description, screenshots and badges;
- privacy policy and support pages;
- app-store title, subtitle, description and screenshots;
- social/OG images;
- email templates and notification branding;
- in-app About, splash, empty-state and onboarding screens;
- favicon and PWA manifest;
- domain/deep-link display strings, while preserving existing verified associations unless intentionally migrated.

## 8. Final QA checklist

- [ ] Display name reads **CoralX** everywhere user-facing.
- [ ] Android application ID is `com.coralx.app`.
- [ ] Firebase configuration belongs to project `coralx-lakshadweep`.
- [ ] Launcher icon uses the selected CoralX artwork.
- [ ] Adaptive icon survives all launcher masks.
- [ ] Splash screen is legible and uncropped on representative devices.
- [ ] Dark UI surfaces use Abyss/Deep Ocean tones.
- [ ] Primary actions use Turquoise with Abyss text where contrast requires it.
- [ ] Coral is reserved for secondary accents and brand moments.
- [ ] No user-facing “MarketX” text remains.
- [ ] Existing functionality, data and user accounts are preserved.
- [ ] Screenshots and store assets use the final lockup and palette.

## 9. Asset paths

| Purpose | Production path |
|---|---|
| Primary logo | `assets/logo/coralx-logo-ai.png` |
| Dark vector logo | `assets/logo/logo-lockup.svg` |
| Light vector logo | `assets/logo/logo-lockup-light.svg` |
| Emblem | `assets/logo/mark.svg` |
| Master app icon | `assets/icon/coralx-app-icon-ai.png` |
| Adaptive-icon foreground | `assets/icon/app-icon-foreground.svg` |
| Master splash artwork | `assets/splash/coralx-splash-ai.png` |
| Portrait splash export | `assets/splash/coralx-splash-1080x1920.png` |
| Palette sheet | `assets/palette/color-palette.png` |
