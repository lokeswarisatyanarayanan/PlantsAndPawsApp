# Feature templates

These are the `ExampleFeature` files with the names swapped for placeholders. They build a list screen that stays live, with delete and an error alert. Copy one template per step, so the owner can read each file before the next.

## Placeholders

| Placeholder | Meaning | In ExampleFeature |
| --- | --- | --- |
| `__Name__` | The feature name | `Example` |
| `__name__` | The feature name, lower case, used to start copy keys | `example` |
| `__Entity__` | The Domain model | `Item` |
| `__entity__` | One of them, lower case | `item` |
| `__entities__` | Several of them, lower case | `items` |

## After copying a template

- Add the standard file header from `readable-swift`. The templates leave it out.
- Run `xcrun swift-format format -i --recursive` on the new folder. It moves `import __Name__Feature` to its alphabetical place, which the format check requires.

## Things to swap by hand

- The fields. The templates use `title` and `createdAt` because `Item` has them. Use the real fields of the model in `Row`, `Fixture` and `PreviewSamples`. `PreviewSamples` makes rows, not models.
- The query. The view model uses `__Entity__Query(sort: .newestFirst, limit: Self.mostRows)`. Use the cases the real query has.
- The text. Every `Text("__name__.something", bundle: .module)` needs that key, with its English words, in the feature's `Resources/Localizable.xcstrings`. Shared words come from `CommonWords`. No words are typed in a Swift file.
- The preview words. Replace the ones in the feature's `Previews/PreviewWords.swift` with words taken from `PlantsAndPaws-kit/Screens`.
- The look. Use only DesignSystem components and tokens. If one is missing, stop and ask.
- The route. `AppWiring.swift.template` shows the shape. Name the `Route` case after the screen.

## Adding more actions

Add a case to the Action, a line to `send(_:)`, and one private function. Guard against a repeat while it runs, as `delete(id:)` does. For an action that validates input and saves, read `add(title:)` in `AppModules/Sources/ExampleFeature/ExampleViewModel.swift`, and split it into steps that fit the function limit in `readable-swift`.
