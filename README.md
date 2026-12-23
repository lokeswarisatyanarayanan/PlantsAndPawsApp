# Plants and Paws

An iOS 27 app built on a small, tested base: Xcode 27, Swift 6.4 in Swift 6 language mode, SwiftUI, Swift Testing.

## Run it

1. Open `PlantsAndPawsApp.xcodeproj` in Xcode 27.
2. Pick a scheme and an iOS 27 simulator, then Run.
   - `PlantsAndPawsApp`: the app. Debug builds are Dev, Release builds are Prod, and both install side by side.
   - `ExamplePreview`: runs only the example feature, on fakes.
3. Before pushing, run `scripts/check.sh`. It checks format, style and import rules, runs every test, and builds Dev, Prod and the preview app with warnings as errors.

`check.sh` uses the iPhone 18 Pro simulator. Override it with `DESTINATION="platform=iOS Simulator,name=..."`. Snapshot images were recorded on that simulator, so another device may need them re-recorded: delete `AppFoundation/Tests/DesignSystemTests/__Snapshots__` and run the tests twice.

## The layers

1. `AppFoundation` is a local package that knows nothing about this app. Copy it between projects unchanged.
2. Its targets: `Core` (logging, errors, flags, `Repository`), `Networking`, `Storage` (settings, Keychain, SwiftData), `DesignSystem`, `FeatureKit` (view model shape, `LoadableView`, `Router`, `ModelHost`), `TestSupport` (fakes).
3. `AppModules` is a local package with this app's code.
4. Its targets: `Domain` (models, rules, protocols), `Data` (the real versions, which will talk to the server and keep items in memory until then), and one target per feature such as `ExampleFeature`.
5. `PlantsAndPawsApp` is a thin app target. It builds `AppContainer`, owns the router and routes, and connects features.
6. Imports point down only: App, then features and Data, then Domain, then AppFoundation.
7. Features import Domain, FeatureKit, DesignSystem and Core. Never each other, never Data.
8. Only Storage imports SwiftData. Only App knows which real versions are used.
9. Every screen has the same shape: a view draws `state` and sends actions to one view model.
10. `ExampleFeature` shows all of it from data to screen. Copy it for new features, delete it later.

## Environments

| Build | Config file | Bundle ID | Name | URL scheme |
| --- | --- | --- | --- | --- |
| Debug | `Config/Dev.xcconfig` | `com.sindhu.PlantsAndPawsApp.dev` | Paws Dev | `plantsandpaws-dev` |
| Release | `Config/Prod.xcconfig` | `com.sindhu.PlantsAndPawsApp` | Plants & Paws | `plantsandpaws` |

Values pass through `Config/PlantsAndPawsApp-Info.plist` and are read once into `AppEnvironment`. Write hosts without `https://`. Keep secrets out of these files.

## Not connected yet

- There is no backend. `Networking` is built and tested against a fake server but the app does not link it. Set `API_HOST` and build a client in `AppContainer` when a server exists.
- There is no database in the running app. Stage 1 is server only, so `ItemMemoryRepository` keeps items in memory and they disappear after a relaunch. It goes when pets replace the example. `SwiftDataRepository` stays in `Storage` for Stage 2.
- There is no login. Add a `signedOut` stage to `AppStage` and wrap the client in `AuthenticatedClient` when it is needed.
- The bundle IDs and the two app icons are placeholders.
