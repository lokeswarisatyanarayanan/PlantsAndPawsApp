# Plants and Paws

An iOS 27 app in SwiftUI, on a small tested base. `README.md` explains how to run it and how the layers fit.

## The rules live in two skills

Read both before writing, changing or reviewing any Swift. Nothing in this file repeats them.

The two that matter most: everything visual comes from DesignSystem, and all copy lives in `Localizable.xcstrings`.

- `.claude/skills/swift-rules/SKILL.md`: structure. Who may import whom, where code goes, the screen shape, dependency injection, concurrency, data, tests, what to use and not use, and what to ask before doing.
- `.claude/skills/readable-swift/SKILL.md`: style. Names, no shorthand, shape and size limits, tests, comments.

## Skills for common jobs

- `new-feature`: add a feature, a screen or a module, one small step at a time. Claude writes, the owner reads and approves each step.
- `new-design-piece`: add a shared view, look, style, colour, spacing value or animation.
- `split-this-file`: split a file that is too long.
- `check-my-change`: review a change before committing.

## Where things are

- `AppFoundation/`: local package that knows nothing about this app's models. Its DesignSystem holds this app's art, icons, font, colours and shared words.
- `AppModules/`: local package with Domain, Data and one target per feature.
- `PlantsAndPawsApp/`: the thin app target.
- `ExamplePreview/`: runs `ExampleFeature` alone, on fakes. The only preview app. New features use previews in their own target.
- `Config/`: build settings for Dev and Prod.
- `scripts/check.sh`: format, style, import rules, all tests, and the Dev, Prod and preview builds.

## Every session

- Run `scripts/check.sh` after every step.
- Commits are attributed to the owner only, and only when she asks for one.

## SwiftUI references

Apple's exported skills are in `.claude/skills/`. Read them before writing SwiftUI:

- `swiftui-specialist`
- `swiftui-whats-new-27` (`@State` as a macro, `alert(item:)`, `reorderable`, `swipeActionsContainer`, toolbar minimize behaviour, `asyncImageURLSession`)
- `app-resizability`
