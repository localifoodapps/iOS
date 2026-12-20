# LocaliFood iOS

SwiftUI app, iOS 26.0+, iPhone only, portrait.

## Environments

Aligned with the Android flavors (`uat`, `prod`) × build types (`debug`, `release`).

| Scheme | Run / Test / Analyze | Profile / Archive |
| --- | --- | --- |
| LocaliFood UAT | `Debug-UAT` | `Release-UAT` |
| LocaliFood Prod | `Debug-Prod` | `Release-Prod` |

| Configuration | Bundle ID | BASE_URL |
| --- | --- | --- |
| Debug-UAT | `com.app.localifood.uat.debug` | `https://uat.example.com/` |
| Release-UAT | `com.app.localifood.uat` | `https://uat.example.com/` |
| Debug-Prod | `com.app.localifood.debug` | `https://api.example.com/` |
| Release-Prod | `com.app.localifood` | `https://api.example.com/` |

Settings live in `Configurations/`:

- `Shared.xcconfig`: base bundle ID, display name, Info.plist path.
- `Environments/UAT.xcconfig`, `Environments/Prod.xcconfig`: `BASE_URL`, `APP_ENVIRONMENT`, bundle ID suffix, Swift condition `UAT` / `PROD`.
- `BuildTypes/Debug.xcconfig`, `BuildTypes/Release.xcconfig`: bundle ID suffix.
- `Info.plist`: exposes `BASE_URL` and `APP_ENVIRONMENT` to the app at runtime.

In xcconfig files `//` starts a comment, so URLs are written as `https:/$()/host/`.
