---
name: swift-rules
description: The architecture rules for this project. Use when writing, changing or reviewing any Swift here, to know where code goes, who may import whom, how a screen is built, and what to ask before doing. Read it together with readable-swift.
---

# Swift rules

These are the structure rules. Style rules live in `readable-swift`. Read both before touching Swift, and run `scripts/check.sh` after every step.

## Layout

- `AppFoundation/`: local package that knows nothing about this app's models. The one exception is DesignSystem, which holds this app's look: its colours, font, art, icons and shared words. It still never imports Domain, and its components take plain values.
- `AppModules/`: local package with this app's code.
- `PlantsAndPawsApp/`: thin app target.
- `ExamplePreview/`: a tiny app that runs the example feature on fakes. It is the only one. A new feature gets previews in its own target instead, with its own `PreviewWords` and sample data.
- `Config/`: `Dev.xcconfig` for Debug, `Prod.xcconfig` for Release.
- Edit targets, settings and packages with `xcrun xcodeproj`. The project file is the JSON `project.xcproj`.

## Who may import whom

Imports point down only: App, then features and Data, then Domain, then AppFoundation. `scripts/check-imports.sh` enforces this.

| Target | May import | Never imports |
| --- | --- | --- |
| Core | Foundation, os | Any other project target, SwiftUI, SwiftData |
| Networking | Core | AppModules |
| Storage | Core, SwiftData | AppModules |
| DesignSystem | Core, SwiftUI | Domain, AppModules |
| FeatureKit | Core, DesignSystem, SwiftUI | AppModules |
| TestSupport | Core | AppModules |
| Domain | Core | SwiftUI, SwiftData, Networking, Storage, DesignSystem, FeatureKit, Data, a feature |
| Data | Domain, Core | A feature, SwiftData |
| A feature | Domain, Core, DesignSystem, FeatureKit, SwiftUI | Another feature, Data, Storage, Networking, TestSupport, SwiftData |
| A feature's tests | The feature, Domain, Core, FeatureKit, TestSupport | Data |
| `ExamplePreview` | Its feature, Domain, Core, FeatureKit, TestSupport | Data, Storage, Networking, SwiftData |
| App | Features, Data, Domain, Core, Storage, FeatureKit | SwiftData |

Only App knows which real versions are used. Domain also holds no URLs.

## Where each kind of code goes

| Place | What lives there | Examples |
| --- | --- | --- |
| Core | Logging, errors, flags, analytics, the repository shape | `Log`, `AppError`, `FeatureFlags`, `Analytics`, `Repository`, `Storable` |
| Networking | Requests and clients | `Request`, `HTTPClient`, `URLSessionClient`, `RetryingClient`, `AuthenticatedClient` |
| Storage | Settings, Keychain, the SwiftData repository | `SettingsStore`, `SettingKey`, `KeychainStore`, `SwiftDataRepository` |
| DesignSystem | Tokens, looks, control styles, shared components, art, icons, shared words | `Theme`, `Spacing`, `Size`, `CardModifier`, `ActionButtonStyle`, `ListRow`, `Art`, `Icon`, `CommonWords` |
| FeatureKit | The screen shape | `ViewModel`, `Loadable`, `LoadableView`, `ModelHost`, `Router` |
| TestSupport | Fakes that work for any app | `InMemoryRepository` |
| Domain | Models, queries, rules, protocols, friendly error text | `Item`, `ItemQuery`, `ItemTitleRule`, `ErrorText` |
| Data | The real repositories, which will talk to the server, and the mocks until then | `ItemMemoryRepository`, `ItemLiveUpdates`, `MockBehaviour` |
| A feature | One screen family | `ExampleDependencies`, `ExampleAction`, `ExampleViewState`, `ExampleViewModel`, `ExampleView`, `ExampleContent`, `ExampleRow` |
| App | Wiring and navigation | `AppContainer`, `AppEnvironment`, `AppState`, `Route`, `DeepLink`, `RootView`, `MainView` |

Sample models for tests live in the feature's test fixture (`ExampleFixture`), because TestSupport cannot see Domain. Sample rows for previews live in the feature's own `Previews` folder.

## The screen shape

- A view draws `state` and sends actions. No logic, formatting, filtering or sorting in `body`.
- A screen is two views. `ExampleView` owns the view model, the alerts and the toolbar. `ExampleContent` draws plain rows and closures, so a preview can hand it a ready state.
- One `@Observable` view model per screen with logic. It conforms to `ViewModel`, has one `send(_:)`, and `state` is `private(set)`.
- State that loads is a `Loadable`. `LoadableView` draws loading, failure and Try Again.
- `ModelHost` creates the view model once from a make function.
- The view model hands over display-ready values, such as `ExampleRow` with a formatted `subtitle`.
- A repeat of an action that is still running is ignored.
- Time-sensitive state changes before the first `await`.
- Cancellation is never shown as an error.
- A feature reports what happened through closures, such as `onSelect`. App owns `Route` and decides where to go.
- Friendly error text comes from `ErrorText` in Domain.
- User-facing text lives in `Localizable.xcstrings`, never in a Swift file. See "Design system and copy".

## Design system and copy

This is the main copy of these rules. The other skills point here.

1. Everything visual comes from DesignSystem: colours, text styles, sizes, spacing, corners, lines, shadows, fades, motion, art and icons. Features and components never type their own.
2. All copy lives in `Localizable.xcstrings`. Never in a Swift file.

The app is light mode only. There are no dark colours, dark previews or dark snapshots.

### Tokens

No bare numbers in `Components`, `Styles`, `Modifiers` or any feature, except 0 and 1. One value for one idea: everything off or done uses `Fade.off`, everything pressed uses `Press.scale`. Snap a gap from the pictures to the nearest `Spacing` value. A point or two away is fine. A number only one animation needs gets a name in a private enum at the top of that file, as `BallBounce` does. If a value is missing, add a token first and say so.

| Token | Values | Use it for |
| --- | --- | --- |
| `Theme` | page, card, sand, line, edge, ink, inkSoft, green, onGreen, pink, onPink, danger, onDanger, dangerSoft | Every colour, read with `@Environment(\.theme)`. `on` colours are for words on that fill |
| `Typography` | day 84, title 52, now 44, heading 32, row 21, body 17, label 16, detail 15, button 20, link 18, smallButton 17, tile 16, tag 14, field 19 | Every piece of text and every symbol, applied with `.textStyle(_:)`. No system font sizes |
| `Spacing` | xSmall 4, small 8, compact 12, medium 16, large 24, xLarge 32 | Every gap and padding |
| `Radius` | small 8, medium 12, chip 14, control 16, large 20, tile 22, sheet 36 | Every corner. small for tags, chip for chips and small buttons, control for buttons and fields, large for rows, tile for tiles and cards, sheet for sheets |
| `Size` | tap 44, button 54, field 56, row 60, smallIcon 20, icon 30, face 58 | tap is the smallest thing a finger can hit, button the main button height, field a field height, row the smallest row height, smallIcon a symbol in a button, icon a picture in a row or button, face a pet or plant picture in a row |
| `Stroke` | line 1.75, field 2, chosen 2.5, chosenTile 3 | line for a resting outline, field for field edges and underlines, chosen for a chosen chip or row, chosenTile for a chosen tile |
| `Fade` | pressed 0.8, off 0.5 | pressed when movement is reduced, off for anything disabled or done |
| `Press` | scale 0.96 | Anything that shrinks when pressed |
| `Shadow` | sticker, chosen, chosenTile | Hard shadows with no blur: under a sticker, behind a chosen chip or row, behind a chosen tile |
| `Tilt` | chosenTile 2 | The lean of a chosen tile, in degrees |
| `Motion` | tap, quick, standard, stick, sheet | Every animation, through `Motion.animation(_:reduceMotion:)` so Reduce Motion stops movement |
| `Haptics` | The named taps | Every haptic |
| `Art`, `Icon`, `IconLook` | Typed names for every picture, and every icon in four looks | Every picture and icon. Never an asset name as a string |

### Pieces and when to use them

| Piece | Use it for |
| --- | --- |
| `.textStyle(_:)` | Any text or symbol |
| `.card()` | A white panel that groups content |
| `.choosable(isChosen:shape:tilt:)` | Anything that can be picked: a tile, a chip or a row. Never a dark or green fill, never a tick |
| `ActionButtonStyle` and `ActionButton` | Every button with words. Kinds: main (one per screen), quiet, pink (fun things), text, danger, dangerFilled. Small and loading versions of each |
| `.floatingGlass` and `IconButton` | A glass button over content, for actions everyone knows. Each needs a spoken name that says what the button does: the cross says Close, not Cancel |
| `ListRow` | Who, what and when in a list, with a picture on the left and a chevron, picture, word or tag on the right |
| `Tag` | A one or two word label: now, late, sorted or plain |
| `Sticker` | A picture with the hard sticker shadow |
| `BallLoader` | Waiting inside a button or beside a line of text |

### Where copy lives

| Kind of copy | Where | How it is read |
| --- | --- | --- |
| Words used in many places: Done, Cancel, Undo, Save, Next, Back, Try again, Add, Delete, OK, Close, Share, Edit, More | `DesignSystem/Resources/Localizable.xcstrings`, keys `common.*` | `CommonWords.done` and so on |
| Words for one feature | That feature's `Resources/Localizable.xcstrings`, keys starting with the feature name | `Text("example.title", bundle: .module)` or `String(localized:bundle:)` |
| Error messages | `Domain/Resources/Localizable.xcstrings`, keys `error.*`, because Domain cannot import DesignSystem | `ErrorText.message(for:)` |
| Preview and snapshot words | One internal file, `PreviewWords.swift`, in the target that needs it. Short, taken from `PlantsAndPaws-kit/Screens`, never invented | `PreviewWords.title` |

- Components never have their own words. They are passed in.
- Before adding a key, look for the same words in the other catalogues.
- FeatureKit has no words of its own. It reads `CommonWords`.

## Dependency injection

- Each feature has one `Dependencies` struct, such as `ExampleDependencies`. It holds protocols and plain closures such as `now` and `makeID`.
- `AppContainer` builds the real ones and has a make function per view model, such as `makeExampleViewModel()`.
- Everything arrives through `init`. No singletons, no globals, no environment lookups for services.
- Tests build `Dependencies` from fakes. Previews build nothing: they pass a ready state into the screen's content view, with no fake repository and no `TestSupport`.
- Wiring a feature to data: the model and its protocol live in Domain, an in-memory mock lives in Data, and `AppContainer` is the only place that picks which one is used. A feature never knows it is talking to a mock.
- Every mock in Data takes a `MockBehaviour`. One launch argument sets it: `-mock slow`, `-mock offline`, `-mock failing` or `-mock empty`. `AppContainer` reads it and hands it to each mock, so every state of a screen can be seen without a server. `ItemMemoryRepository` shows how a mock follows it, and new mocks copy that. Each behaviour has a test.

## Concurrency

- Swift 6 language mode, tools version 6.4, iOS 27. Warnings are errors in `check.sh`.
- Every target has Approachable Concurrency, ExistentialAny and MemberImportVisibility. Packages also enable NonisolatedNonsendingByDefault and InferIsolatedConformances.
- MainActor by default: App, FeatureKit, every feature, `ExamplePreview`, the app unit tests.
- Nonisolated by default: everything else. Mark UI code there `@MainActor`.
- In a MainActor target, mark plain value types `nonisolated` and `Sendable`, as `ExampleAction` and `ExampleViewState` do.
- Heavy imports go in a `ModelActor`.
- No way around the checker: see the don't use list.

## Data

- `Repository<Entity>` in Core: `fetch`, `save` (insert or update by id), `delete`, and `changes` for live lists.
- A Domain model is a plain struct that conforms to `Storable` and names its `Query` type. The query's `apply(to:)` defines filtering, sorting and limiting, and fakes use it.
- `Data` will talk to the server. Stage 1 is server only, so the app opens no database. Until the server exists, `ItemMemoryRepository` keeps items in memory, and they disappear after a relaunch.
- Photos: a small thumbnail inline, the full image as a separate model with external storage. Never store file paths.

## Tests

- Swift Testing for logic, in struct suites. XCTest for the one UI test.
- Domain rules: every rule, parameterised.
- View models: load, success, failure, retry, and a repeated action while one is running.
- `DataTests` proves the real repository matches the Domain query rules. Add new queries to `ItemSamples.queries`.
- Keychain tests live in `PlantsAndPawsAppTests` because the Keychain needs a host app.
- Snapshot tests cover every design system piece in normal and very large text. A test also proves the font loads and every typed picture and icon name exists.
- Tests run in parallel and share nothing. Every bug fix comes with a test.

## Use and don't use

| Use | Don't use |
| --- | --- |
| `@Observable` with `ModelHost` | ObservableObject, @Published, @StateObject, @EnvironmentObject |
| `NavigationStack` with `Router` | NavigationView |
| async and await, `AsyncThrowingStream` | Completion handlers, Combine, DispatchQueue |
| Structured tasks and `.task` | Task.detached |
| `Log.logger(category:)` | print |
| `Dependencies` through `init` | Singletons |
| `guard let`, typed errors, `#require` in tests | Force unwraps, try!, as! |
| Generics and `some View` | AnyView |
| `Sendable` value types and actors | @unchecked Sendable, nonisolated(unsafe) |
| `Theme`, `Typography`, `Spacing`, `Radius`, `Size`, `Stroke`, `Fade`, `Press`, `Shadow`, `Motion` | Raw colours, sizes, fonts or animations. `.system(size:)`, `Color(red:)`, a raw corner radius |
| A token, or a named number in a private enum | A bare number other than 0 and 1 in `Components`, `Styles`, `Modifiers` or a feature |
| A key in `Localizable.xcstrings`, `CommonWords`, `ErrorText` | Text shown to people written in a Swift file |
| `PreviewWords` | Invented words in previews and snapshots |
| DesignSystem components | A private view in a feature that copies one |

## Stop and ask first

- A feature needs a component or token DesignSystem does not have. Do not build a private version.
- A new library.
- A new generic type. The allowed ones are `Repository`, `Request`, `Loadable`, `Router`, `SettingKey` and `ModelHost`, plus their direct implementations.
- Breaking an import rule.
- A new package.
- Adding a file to the allow list in `scripts/check-style.sh`.
- Setting up paid CI, or choosing the final bundle ID or licence.
- Committing to git.
