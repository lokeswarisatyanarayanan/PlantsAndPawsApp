---
name: new-design-piece
description: Adds a shared piece to the design system. Use when asked for a shared view, a button look, a card, a modifier, a colour, a spacing value or an animation.
---

# New design piece

Follow `swift-rules` for structure and `readable-swift` for style. Everything here goes in `AppFoundation/Sources/DesignSystem`, which never imports Domain. The token list, the list of pieces and the copy rules are in `swift-rules`, under "Design system and copy". Read that section first.

## Steps

1. **Check what exists.** Before building, look for an existing token and an existing component in the `Tokens`, `Modifiers`, `Styles` and `Components` folders and `Theme.swift`. If something close exists, extend it and say so, instead of adding a new piece. If a value is missing, add a token first and say so. Never type the number into the piece.
   Then open the piece's picture in `PlantsAndPaws-kit/Pieces`. If it disagrees with `PlantsAndPaws-kit/Screens`, Screens wins. Never add that folder to a target.
2. **Decide the kind.**

   | Kind | When | Folder | Example | Template |
   | --- | --- | --- | --- | --- |
   | Token | A value: spacing, size, radius, line, fade, shadow, font, animation, haptic | `Tokens/` | `Spacing`, `Size`, `Motion` | `Token.swift.template` |
   | Modifier | A look that any view can wear | `Modifiers/` | `CardModifier` with `.card()` | `Modifier.swift.template` |
   | Style | The look of a control | `Styles/` | `ActionButtonStyle` with `.main` | `Style.swift.template` |
   | Component | A layout made of several views | `Components/` | `ListRow` | `Component.swift.template` |

   A colour is a token with two parts: a colour set in `Resources/Colors.xcassets` with one light value, and a property on `Theme`, added to its `init` and to `Theme.standard`. Views read it with `@Environment(\.theme)`.
3. **Take plain values.** A component takes `String`, `Bool`, `Image`, numbers and closures. Never a Domain model. A component has no words of its own: every word is passed in, and a spoken name is passed in too.
   A picture or icon is a new image set in `Resources/Art.xcassets` or `Resources/Icons.xcassets` plus a case on `Art` or `Icon`. `ResourceTests` proves every name has a picture.
4. **Add previews.** Every modifier, style and component gets two previews, normal and very large text, and between them they show every state: off, loading, chosen, done. Words come from `Previews/PreviewWords.swift`, which holds only words seen in `PlantsAndPaws-kit/Screens`. The templates include them.
5. **Add a snapshot test.** Add one test to a suite in `AppFoundation/Tests/DesignSystemTests`, such as `ButtonSnapshotTests`, from `SnapshotTest.swift.template`. It runs once for each `SnapshotVariant`. The suite uses `@testable import DesignSystem` so it can read `PreviewWords`. Run the tests twice: the first run records the images in `__Snapshots__` and fails, the second passes. Look at the recorded images before going on. Glass does not draw in a snapshot, so check glass pieces in a rendered preview.
6. **Replace raw values.** Search the features and the app for the raw colour, size, font or animation the new piece replaces, and use the piece instead. List each place changed.
7. Run `scripts/check.sh`.
8. **Compare with the picture.** Put the recorded snapshot next to the piece's picture in `PlantsAndPaws-kit/Pieces` and list every difference before finishing.
9. **Add the piece to the list** under "Pieces and when to use them" in `swift-rules`, and a new token to the token table there.

## Templates

They are in `templates/`, next to this file. Read the one for the kind chosen in step 2, and `SnapshotTest.swift.template` at step 5. Copy the file, drop `.template`, and swap the placeholders:

- `__Piece__` is the name, such as `Card` or `ListRow`.
- `__piece__` is the same name starting lower case, such as `card`.

Then add the standard file header from `readable-swift`, which the templates leave out.

## Finish

Say which kind was chosen and why, whether something existing was extended, any token added, the files created, the raw values replaced, and how the result differs from the picture in `Pieces`.
