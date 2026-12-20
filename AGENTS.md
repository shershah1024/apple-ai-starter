# Rules for AI agents

One SwiftUI app, one target (`MyFirstApp`), two platforms: iOS 17+ and macOS 14+. No third-party packages.

## Guardrails

1. **Project settings live in `project.yml`.** Never edit `MyFirstApp.xcodeproj` or its `.pbxproj` by hand. After changing `project.yml`, or adding, renaming or deleting a file, run `xcodegen generate`. If it is missing: `brew install xcodegen`.
2. **All styling lives in `MyFirstApp/Theme.swift`.** No raw colors, font sizes, spacing or corner radii in views. If a value is missing, add it to `Theme` first.
3. **Declare permissions before using them.** A missing usage text crashes the app.
   - Usage text (camera, microphone, location...): add `INFOPLIST_KEY_NS...UsageDescription` in `project.yml`.
   - Mac App Sandbox: add the matching key in `MyFirstApp/MyFirstApp.entitlements`. Network calls need `com.apple.security.network.client`; the microphone needs `com.apple.security.device.audio-input`. Never turn the sandbox off.
4. **Keep the deployment targets** (iOS 17.0, macOS 14.0). Wrap newer APIs in `if #available(...)` with a fallback. Do not raise the targets unless the user asks.
5. **Keep both platforms building.** Put platform-only code inside `#if os(macOS)` or `#if os(iOS)`.
6. **No new dependencies** unless the user agrees. Try Apple frameworks first.
7. **Do not change signing** (`DEVELOPMENT_TEAM`, bundle ID) unless the user asks. Never commit API keys or other secrets.
8. **Protect saved data.** When you add a field to `Capture`, make it optional, or old saved files will not load.

## Files

| File | Job |
|---|---|
| `project.yml` | Targets, bundle ID, signing, permissions |
| `MyFirstApp/MyFirstApp.swift` | App entry point, window, Mac menu bar item |
| `MyFirstApp/Theme.swift` | Design system |
| `MyFirstApp/ContentView.swift` | Main screen |
| `MyFirstApp/MenuBarView.swift` | Mac menu bar panel |
| `MyFirstApp/CaptureStore.swift` | Data, saved as JSON on the device |
| `MyFirstApp/AddCaptureIntent.swift` | Siri, Shortcuts and Spotlight action |

## Build and verify

Run both builds after every change. The work is not done until both print `BUILD SUCCEEDED`.

```sh
xcodegen generate

# Mac
xcodebuild -project MyFirstApp.xcodeproj -scheme MyFirstApp \
  -destination 'platform=macOS' -derivedDataPath build/mac -quiet build && echo "BUILD SUCCEEDED"

# iPhone Simulator
xcodebuild -project MyFirstApp.xcodeproj -scheme MyFirstApp \
  -destination 'generic/platform=iOS Simulator' -derivedDataPath build/ios -quiet build && echo "BUILD SUCCEEDED"
```

Then run it and look at it:

```sh
# Mac
open build/mac/Build/Products/Debug/MyFirstApp.app

# iPhone Simulator (pick a device from: xcrun simctl list devices available)
xcrun simctl boot "<device name>"
xcrun simctl install booted build/ios/Build/Products/Debug-iphonesimulator/MyFirstApp.app
xcrun simctl launch booted com.yourname.myfirstapp
xcrun simctl io booted screenshot build/screen.png
```

Real iPhone (needs `DEVELOPMENT_TEAM` set in `project.yml`):

```sh
xcrun devicectl list devices
xcodebuild -project MyFirstApp.xcodeproj -scheme MyFirstApp \
  -destination 'generic/platform=iOS' -derivedDataPath build/device -allowProvisioningUpdates -quiet build
xcrun devicectl device install app --device <device-id> build/device/Build/Products/Debug-iphoneos/MyFirstApp.app
xcrun devicectl device process launch --device <device-id> com.yourname.myfirstapp
```

If the bundle ID changed in `project.yml`, use the new one in these commands.
