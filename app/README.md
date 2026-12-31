# CoralX — Flutter App

> **One Ocean. Ten Islands. One Marketplace.**

CoralX marketplace app for Lakshadweep: a premium dark-ocean UI where island
sellers list pantry, wellness, seafood and handmade goods from all ten islands.

| Setting | Value |
|---|---|
| App name | **CoralX** |
| Flutter project name | `coralx` |
| Android package / applicationId | **`com.coralx.app`** |
| Firebase project ID | **`coralx-lakshadweep`** |
| Bundle ID (iOS) | `com.coralx.app` |

The brand kit (logo, icon, splash, palette, guidelines) lives one level up in
`../` (`../assets`, `../docs`, `../config`). Key assets are copied into
`assets/branding/`.

---

## What's inside

```
lib/
├── main.dart                  entry point (Firebase bootstrap + provider)
├── app.dart                   splash → shell (Home · Shop · Basket · Account)
├── core/
│   ├── brand_colors.dart      CoralX palette + Reef/Ocean/Wave gradients
│   ├── brand_theme.dart       dark Material 3 theme (Poppins + Inter)
│   ├── firebase_bootstrap.dart demo-mode-safe Firebase init
│   └── firebase_options.dart  placeholder — replaced by flutterfire configure
├── data/
│   ├── mock_data.dart         local demo catalogue (8 island products)
│   ├── models/                Product, CartItem, AppUser
│   ├── repositories/          ProductRepository (Firestore + fallback),
│   │                          OrderRepository (Firestore orders)
│   └── services/              AuthService (Firebase Auth / demo)
├── features/
│   ├── splash/                branded launch screen
│   ├── home/                  hero, categories, featured grid, island strip
│   ├── shop/                  search + category + island filtering
│   ├── product/               product detail page
│   ├── cart/                  basket + checkout (order placement)
│   └── account/               sign-in/register (Firebase Auth) + profile
├── state/shop_state.dart      cart, favourites, filters, account (ChangeNotifier)
└── widgets/                   ocean backdrop, wordmark, Reef button, product card
```

### Demo mode vs Firebase mode

The app runs **fully offline in demo mode** (mock catalogue, guest account,
local orders). As soon as Firebase is configured it switches automatically:

- catalogue reads the Firestore **`products`** collection (falls back to the
  demo catalogue if empty/unreachable),
- sign-in/registration use **Firebase Auth**,
- checkout writes orders to the Firestore **`orders`** collection.

## Run it

This scaffold was hand-authored (the sandbox has no Flutter SDK), so first let
Flutter generate the platform runners that are meant to be tool-generated:

```bash
cd coralx/app
flutter create --platforms=android,ios,web --project-name coralx .
flutter pub get
flutter run
```

> `flutter create .` only fills in *missing* files (Gradle wrapper, desktop
> folders if requested, `.metadata`, plugin registrants). It does not overwrite
> the `lib/`, `test/`, `android/app/src`, `ios/Runner` or `web` CoralX files.
> If your Flutter version regenerates `MainActivity`/`styles.xml`, re-apply
> the CoralX values from `../config/branding-spec.md`.

## Connect Firebase (`coralx-lakshadweep`)

1. Create/open the Firebase project with ID **`coralx-lakshadweep`**.
2. Enable **Cloud Firestore** and **Authentication** (Email/Password provider).
3. Register the Android app with package name **`com.coralx.app`** (and the
   iOS app with bundle ID `com.coralx.app`).
4. From this folder, generate the real configuration:

   ```bash
   dart pub global activate flutterfire_cli
   flutterfire configure --project=coralx-lakshadweep
   ```

   This writes `android/app/google-services.json`,
   `ios/Runner/GoogleService-Info.plist` and replaces
   `lib/core/firebase_options.dart` with real options — set
   `DefaultFirebaseOptions.firebaseConfigured` handling is generated for you;
   simply remove the placeholder guard in `firebase_bootstrap.dart` if the
   generated file is used directly. No credentials exist in this repo by
   design — never commit `google-services.json` secrets beyond the standard
   (non-secret) client config files FlutterFire produces.
5. Seed Firestore with a `products` collection (fields: `name`, `island`,
   `category`, `price`, `unit`, `imageAsset`, `rating`, `reviews`,
   `description`, `seller`, `badge`) — see `lib/data/models/product.dart`.
   Product images can be hosted in Firebase Storage; put the download URL in
   `imageAsset` (update the card widget to use `Image.network` for URLs).

## Branding applied

- **Name:** `CoralX` everywhere (`strings.xml`, manifest, iOS `CFBundleName`,
  web title/manifest, `MaterialApp.title`).
- **Package:** `com.coralx.app` (`build.gradle.kts`, `MainActivity` path).
- **Icon:** selected AI master exported to every Android density (legacy,
  round and adaptive with Abyss background + safe-zoned foreground), the full
  iOS app-icon set and web/PWA icons.
- **Splash:** Android 12+ splash theme (icon on Abyss `#030E17`), iOS launch
  screen in Abyss, plus the in-app branded splash using the CoralX lockup.
- **Palette/theme:** exact CoralX tokens from `../config/coralx-brand.json`
  (Abyss `#030E17`, Turquoise `#16D8C3`, Coral `#FF6A55`, Sand `#F4EAD9`…),
  Poppins display + Inter UI fonts bundled in `assets/fonts/`.

## Tests

```bash
flutter test
```

Covers catalogue filtering, cart totals/delivery threshold and the branded
splash screen.
