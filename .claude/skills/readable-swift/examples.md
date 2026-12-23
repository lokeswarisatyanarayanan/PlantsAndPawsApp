# Before and after

One example per rule in `SKILL.md`, in the same order. Where possible the "after" is real code from this project.

## Names

### Full words

Before: `let cfg = ModelConfiguration(schema: schema)`

After: `let configuration = ModelConfiguration(schema: schema)`

### A function name is a verb phrase

Before: `func validation(_ title: String) throws(ItemTitleError) -> String`

After: `func validated(_ title: String) throws(ItemTitleError) -> String`

Before: `func launch()` and `func launchDone()`

After: `func startLaunching()` and `func finishLaunching()`

### A Boolean reads as a statement

Before: `private var observing = false`

After: `private var isObserving = false`

### A call reads like a sentence

Before: `router.set(routes)`

After: `router.replace(with: routes)`

Before: `ErrorText.get(error)`

After: `ErrorText.message(for: error)`

### No vague names

Before: `let data = try await dependencies.items.fetch(query)`

After: `let items = try await dependencies.items.fetch(query)`

Before: `final class ItemManager`

After: `final class ItemMemoryRepository`, which says what it is.

### A type name says what it is

Before: `struct ItemStruct`, `final class ExampleObservableObject`

After: `struct Item`, `final class ExampleViewModel`

## No shorthand

### Explicit return

Before:

```swift
private func isCancellation(_ error: any Error) -> Bool {
    error is CancellationError || Task.isCancelled
}
```

After:

```swift
private func isCancellation(_ error: any Error) -> Bool {
    return error is CancellationError || Task.isCancelled
}
```

### Every closure parameter is named

Before: `let parts = url.pathComponents.filter { $0 != "/" }`

After:

```swift
let parts = url.pathComponents.filter { part in
    return part != "/"
}
```

### No ternary inside a ternary

Before: `.opacity(isEnabled ? (configuration.isPressed ? 0.7 : 1) : 0.4)`

After:

```swift
private var opacity: Double {
    guard isEnabled else {
        return 0.4
    }
    if configuration.isPressed {
        return 0.7
    }
    return 1
}
```

### Write the type name, not .init

Before: `state.alert = .init(message: message)`

After: `state.alert = ExampleAlert(message: message)`

### No long chains

Before:

```swift
let titles = items.filter { item in return !item.title.isEmpty }.sorted { first, second in
    return first.createdAt > second.createdAt
}.map { item in return item.title }
```

After:

```swift
let titledItems = items.filter { item in
    return !item.title.isEmpty
}
let newestFirst = titledItems.sorted { first, second in
    return first.createdAt > second.createdAt
}
let titles = newestFirst.map { item in
    return item.title
}
```

### No single letter generic names

Before: `enum Loadable<T>`, `protocol Repository<E>`

After: `enum Loadable<Value>`, `protocol Repository<Entity>`

### No custom operators

Before: `let all = defaults <+> overrides`

After: `let all = defaults.merged(with: overrides)`

### Write the type when it isn't obvious

Before: `let items = database.makeItemRepository()`

After: `let items: any Repository<Item> = database.makeItemRepository()`

Fine without a type: `let titleRule = ItemTitleRule()`

## Shape

### One idea per line

Before: `isObserving = true; defer { isObserving = false }`

After:

```swift
isObserving = true
defer {
    isObserving = false
}
```

### guard at the top

Before:

```swift
private func open(_ url: URL) {
    if let routes = DeepLink.routes(for: url) {
        router.replace(with: routes)
    }
}
```

After:

```swift
private func open(_ url: URL) {
    guard let routes = DeepLink.routes(for: url) else {
        return
    }
    router.replace(with: routes)
}
```

### At most two levels of nesting

Before:

```swift
do {
    for try await items in dependencies.items.changes(query) {
        if !items.isEmpty {
            for item in items {
                rows.append(ExampleRow(item: item))
            }
        }
    }
} catch {
    showListFailure(error)
}
```

After:

```swift
do {
    try await showEachChange()
} catch {
    showListFailure(error)
}
```

### A function does one thing

Before: `func validateAndSave(title: String) async`

After: `titleRule.validated(title)` in Domain, then `dependencies.items.save(item)` in the view model.

### A function is at most about 20 lines

Before: one `add(title:)` that validates, builds the item, saves and reports the error.

After: `add(title:)` reads as four short calls, and each step is its own private function.

### A view body is at most about 30 lines

Before: `body` holds the list, the empty state, the toolbar and two alerts.

After:

```swift
public var body: some View {
    LoadableView(state: viewModel.state.list, retry: retry) { rows in
        list(of: rows)
    }
    .navigationTitle(Text("Items", bundle: .module))
    .toolbar {
        addButton
    }
}
```

### One main type per file, about 150 lines

Before: `ExampleViewModel.swift` also declares `ExampleAction`, `ExampleViewState` and `ExampleAlert`.

After: `ExampleAction.swift`, `ExampleViewState.swift`, `ExampleAlert.swift`, `ExampleViewModel.swift`.

### Classes are final, structs and enums by default

Before: `public class ExampleViewModel`, `class ExampleRow`

After: `public final class ExampleViewModel`, `public struct ExampleRow`

### Order inside a type

Before: a private helper above `init`, and `send(_:)` at the bottom.

After, as in `ExampleViewModel`: stored properties, `init`, `send(_:)`, then the private functions in the order `send` calls them.

### Related lines together, a blank line between steps

Before:

```swift
deleting.insert(id)
try await dependencies.items.delete(id: id)
logger.notice("Deleted an item")
deleting.remove(id)
```

After:

```swift
deleting.insert(id)
defer {
    deleting.remove(id)
}

try await dependencies.items.delete(id: id)
logger.notice("Deleted an item")
```

## Numbers and copy

### A number has a name

Before:

```swift
.padding(.vertical, 6)
.frame(minHeight: 60)
.opacity(isDone ? 0.55 : 1)
```

After:

```swift
.padding(.vertical, Spacing.xSmall)
.frame(minHeight: Size.row)
.opacity(isDone ? Fade.off : 1)
```

### A copy key is short and clear

Before:

```swift
Text("Add your first item with the plus button.", bundle: .module)
Text("Cancel", bundle: .module)
```

After:

```swift
Text("example.empty.detail", bundle: .module)
Text(verbatim: CommonWords.cancel)
```

## Tests

### A test name is a sentence about behaviour

Before: `@Test func testSave2()`

After: `@Test func savingTwiceUpdatesTheSameRecord()`

### Set up, act, check

Before:

```swift
@Test func deleteRemovesTheItem() async throws {
    let item = ExampleFixture.item("Gone soon")
    let fixture = ExampleFixture(items: [item])
    let viewModel = ExampleViewModel(dependencies: fixture.dependencies)
    await viewModel.send(.delete(id: item.id))
    #expect(try await fixture.repository.fetch(ItemQuery()).isEmpty)
}
```

After:

```swift
@Test func deleteRemovesTheItem() async throws {
    let item = ExampleFixture.item("Gone soon")
    let fixture = ExampleFixture(items: [item])
    let viewModel = ExampleViewModel(dependencies: fixture.dependencies)

    await viewModel.send(.delete(id: item.id))

    #expect(try await fixture.repository.fetch(ItemQuery()).isEmpty)
}
```

## Comments

### No code comments

Before:

```swift
// Ignore a second tap while the first save is running
guard !state.isSaving else {
    return
}
```

After: the same code without the comment. `isSaving` already says it.

### The standard header

Before: a file that starts at `import Foundation`.

After:

```swift
//
//  ExampleRow.swift
//  ExampleFeature
//
//  Created by Sindhu on 23/12/26.
//

import Domain
import Foundation
```

### The tools version line stays

`// swift-tools-version: 6.4` is the first line of both `Package.swift` files. Never remove it.
