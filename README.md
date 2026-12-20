# LocaliFood iOS

SwiftUI app, iOS 26.0+, iPhone only, portrait.

## Environments

Aligned with the Android flavors (`uat`, `prod`) × build types (`debug`, `release`).

| Scheme | Run / Test / Analyze | Profile / Archive |
| --- | --- | --- |
| LocaliFood UAT | `Debug-UAT` | `Release-UAT` |
| LocaliFood Prod | `Debug-Prod` | `Release-Prod` |

| Configuration | Bundle ID | SUPABASE_URL |
| --- | --- | --- |
| Debug-UAT | `com.app.localifood.uat.debug` | `https://dhzscpbjhmwostkcacim.supabase.co/` |
| Release-UAT | `com.app.localifood.uat` | `https://dhzscpbjhmwostkcacim.supabase.co/` |
| Debug-Prod | `com.app.localifood.debug` | `https://dhzscpbjhmwostkcacim.supabase.co/` |
| Release-Prod | `com.app.localifood` | `https://dhzscpbjhmwostkcacim.supabase.co/` |

Settings live in `Configurations/`:

- `Shared.xcconfig`: base bundle ID, display name, Info.plist path.
- `Environments/UAT.xcconfig`, `Environments/Prod.xcconfig`: `SUPABASE_URL`, `SUPABASE_PUBLISHABLE_KEY`, `APP_ENVIRONMENT`, bundle ID suffix, Swift condition `UAT` / `PROD`.
- `BuildTypes/Debug.xcconfig`, `BuildTypes/Release.xcconfig`: bundle ID suffix.
- `Info.plist`: exposes `APP_ENVIRONMENT`, `SUPABASE_URL` and `SUPABASE_PUBLISHABLE_KEY` to the app at runtime.

UAT and Prod currently point to the same Supabase project, as on Android. The publishable key is meant to ship in the app; never put a `service_role` / secret key here.

In xcconfig files `//` starts a comment, so URLs are written as `https:/$()/host/`.

## Theme

Same values as the Android theme (`ui/theme/` in the Android repo).

- **Colors**: `LocaliFood/Assets.xcassets/Colors`. Brand colors (`LocaliGreen`, `LocaliGold`, `LocaliCream`, `LocaliOlive`) and Material roles with a light and a dark value (`LocaliPrimary`, `LocaliOnPrimary`, `LocaliBackground`, ...). Xcode generates a Swift name for each one: `.foregroundStyle(.localiPrimary)`.
- **Text styles**: `LocaliFood/Theme/LocaliTypography.swift`. Noto Serif in 5 weights, with the Material 3 scale used on Android: `Text("...").localiTextStyle(.headlineLarge)`. Font files are in `LocaliFood/Resources/Fonts` and are listed in `Configurations/Info.plist` (`UIAppFonts`).
- **Shapes**: `LocaliFood/Theme/LocaliShape.swift` (`small` 4 pt, `medium` 8 pt, `large` 16 pt, `dialog` for bottom sheets).
- **Preview**: open `LocaliFood/Theme/ThemePreview.swift` with the Canvas to see everything in light and dark mode.
