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

## CI

`.github/workflows/ios-build.yml` runs on every pull request to `main` (GitHub Actions, `macos-26` runner, default Xcode): it builds the `LocaliFood UAT` scheme for the iPhone 17 simulator and runs the unit tests (`LocaliFoodTests`), without code signing. UI tests are not run in CI to save macOS minutes. It can also be started by hand from the Actions tab (Run workflow).
