---
name: new-feature
description: Adds a new feature to this project one small step at a time. Use when asked to add a feature, add a screen, build a new screen, or create a new module. Claude writes the code, and the owner reads and approves each step before the next.
---

# New feature

Follow `swift-rules` for structure and `readable-swift` for style. This skill only gives the order of work.

## How we work

Claude writes all the code. The owner watches, reads it and approves it.

- Before each step, tell her in two or three plain sentences what you are about to write, which files, and why.
- Write one small step at a time, small enough to read in one go. Then stop.
- After each step, show her the files in the order she should read them, with one sentence for each saying what it does.
- Wait for her to say okay before the next step. If she says something is hard to read, rewrite it. Do not explain it to her instead.
- Before you show a step, read the code back to yourself out loud. Fix anything that does not sound like a sentence, then show her.

The order of work under Steps is the checklist. One numbered step is usually several small steps for her to read, so split it: one file or one idea at a time.

## Look and copy

The rules are in `swift-rules`, under "Design system and copy". For a feature they mean:

- A feature is built only from DesignSystem components and tokens. If one is missing, stop and ask. Do not build a private version.
- Every word goes in the feature's `Resources/Localizable.xcstrings`, under a clear key that starts with the feature name.
- Shared words, such as Cancel and Save, come from `CommonWords` in DesignSystem. Error messages come from `ErrorText` in Domain.
- Preview words go in the feature's own `Previews/PreviewWords.swift`, taken from `PlantsAndPaws-kit/Screens`.

## Ask first

Before any plan or code, ask the owner these four questions and wait for the answers:

1. What is the feature called?
2. What does the screen show, and what can the user do?
3. Which data does it need, and does that data exist in Domain already?
4. Where does it open from: a tab, a push, a sheet or a deep link?

If she asks for a dry run, list the files from "Files for a feature" below with the names filled in, and change nothing.

## Names

- `__Name__` is the feature name, such as `Example`. The target is `__Name__Feature`. `__name__` is the same name in lower case, such as `example`, and starts every copy key.
- `__Entity__` is the Domain model, such as `Item`. `__entity__` and `__entities__` are its lower case forms, such as `item` and `items`.

## Steps

Run `scripts/check.sh` after each step, and fix what it reports before moving on.

1. **Domain.** In `AppModules/Sources/Domain`, add the model, its query, filter and sort, and any rule, each in its own file, as `Item`, `ItemQuery`, `ItemFilter`, `ItemSort` and `ItemTitleRule` do. Add friendly text for new errors to `ErrorText`, with `error.*` keys in Domain's `Localizable.xcstrings`. Add the protocol the feature will depend on here too. Test every rule in `AppModules/Tests/DomainTests`. Skip this step when the data exists already.
2. **Data.** In `AppModules/Sources/Data`, add the repository for the model. Data will talk to the server. Until the server exists, keep the model in an in-memory mock, as `ItemMemoryRepository` does. The mock takes a `MockBehaviour` and follows it the way `ItemMemoryRepository` does, so `-mock slow`, `-mock offline`, `-mock failing` and `-mock empty` work for it too. Test each one, as `ItemMockBehaviourTests` does. In `AppModules/Tests/DataTests`, add samples and repository tests, as `ItemSamples` and `ItemRepositoryTests` do.
3. **TestSupport.** Reuse `InMemoryRepository`. Add a fake to `AppFoundation/Sources/TestSupport` only for a new protocol in Core, and keep it free of app names. Sample models go in the fixture in step 5. Sample rows for previews go in the feature's `Previews` folder in step 8.
4. **Feature target.** Create `AppModules/Sources/__Name__Feature` from the templates: Dependencies, Action, ViewState, Alert, Row, ViewModel, View, Content. The View owns the view model, the alerts and the toolbar. The Content draws plain rows and closures and knows nothing about the view model. Add `Resources/Localizable.xcstrings` with every word the view shows, under clear keys. Use `CommonWords` for shared words instead of adding them again. Add the target entries from `templates/PackageTargets.swift.template` to `AppModules/Package.swift`.
5. **View model tests.** Create `AppModules/Tests/__Name__FeatureTests` from the Fixture and ViewModelTests templates. Cover every view model case listed under Tests in `swift-rules`: load, success, failure, retry and a repeated action.
6. **AppContainer.** This is the only place that picks the mock or the real repository. The feature never knows which it got. Add the repository, a private make function for the Dependencies, and a make function for the view model, from `templates/AppWiring.swift.template`.
7. **App.** Add a case to `Route`, connect it in `MainView`, and add a case to `DeepLink` when the screen opens from a link. Test the link in `PlantsAndPawsAppTests/DeepLinkTests.swift`.
8. **Previews.** No new app. In the feature's own target, add a `Previews` folder from the PreviewWords, PreviewSamples and Previews templates. A preview passes a ready state straight into the screen's content view: the list, empty and very large text. No fake repositories, no view model, and no `TestSupport`. `ExamplePreview` stays as the one preview app and is not copied.
9. **README.** Update the layer list in `README.md` and the layout in `swift-rules` when the module list changed. `scripts/check.sh` and `scripts/check-imports.sh` pick up a new feature folder on their own.

## Templates

They are in `templates/`, next to this file. Read `templates/README.md` first, then each template when its step comes up. Copy the file, drop `.template`, and swap the placeholders.

| Template | Becomes |
| --- | --- |
| `Dependencies.swift.template` | `__Name__Dependencies.swift` |
| `Action.swift.template` | `__Name__Action.swift` |
| `ViewState.swift.template` | `__Name__ViewState.swift` |
| `Alert.swift.template` | `__Name__Alert.swift` |
| `Row.swift.template` | `__Name__Row.swift` |
| `ViewModel.swift.template` | `__Name__ViewModel.swift` |
| `View.swift.template` | `__Name__View.swift` |
| `Content.swift.template` | `__Name__Content.swift` |
| `Fixture.swift.template` | `__Name__Fixture.swift` |
| `ViewModelTests.swift.template` | `__Name__ViewModelTests.swift` |
| `PreviewWords.swift.template` | `Previews/PreviewWords.swift` |
| `PreviewSamples.swift.template` | `Previews/__Name__PreviewSamples.swift` |
| `Previews.swift.template` | `Previews/__Name__Previews.swift` |
| `PackageTargets.swift.template` | Entries in `AppModules/Package.swift` |
| `AppWiring.swift.template` | Additions to `AppContainer`, `Route` and `MainView` |

For a pushed detail screen that loads one record, copy `ExampleDetailAction`, `ExampleDetailViewModel` and `ExampleDetailView` the same way.

## Files for a feature

New, when the data is new:

- `AppModules/Sources/Domain/__Entity__.swift`, `__Entity__Query.swift`, `__Entity__Filter.swift`, `__Entity__Sort.swift`, and one file per rule and error
- `AppModules/Tests/DomainTests/__Entity__QueryTests.swift`, and one test file per rule
- `AppModules/Sources/Data/__Entity__MemoryRepository.swift`, until Data talks to the server
- `AppModules/Tests/DataTests/__Entity__Samples.swift`, `__Entity__RepositoryTests.swift`

New, always:

- `AppModules/Sources/__Name__Feature/`: `__Name__Dependencies.swift`, `__Name__Action.swift`, `__Name__ViewState.swift`, `__Name__Alert.swift`, `__Name__Row.swift`, `__Name__ViewModel.swift`, `__Name__View.swift`, `__Name__Content.swift`, `Resources/Localizable.xcstrings`, and `Previews/` with `PreviewWords.swift`, `__Name__PreviewSamples.swift`, `__Name__Previews.swift`
- `AppModules/Tests/__Name__FeatureTests/`: `__Name__Fixture.swift`, `__Name__ViewModelTests.swift`

Changed:

- `AppModules/Package.swift`
- `AppModules/Sources/Domain/ErrorText.swift` and `Resources/Localizable.xcstrings`, for new errors
- `PlantsAndPawsApp/AppContainer.swift`, `Route.swift`, `MainView.swift`, and `DeepLink.swift` for a link
- `PlantsAndPawsAppTests/DeepLinkTests.swift`, for a link
- `PlantsAndPawsApp.xcodeproj/project.xcproj`, for the new package product
- `README.md`

## Finish

After the last step, say which steps of the checklist are done, list every file created and changed, give the result of the last `scripts/check.sh`, and name anything the owner should decide.
