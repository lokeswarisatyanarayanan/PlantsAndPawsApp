---
name: readable-swift
description: The readability rules for this project. Use when writing or changing any Swift here, so names, function shape, file size, tests and comments all follow one plain style. Read it together with swift-rules.
---

# Readable Swift

These are the style rules. Structure rules live in `swift-rules`. Read both before touching Swift.

Every rule has a before and after example in `examples.md`, next to this file. Read it the first time you write Swift in a session, and again whenever a rule is unclear.

## How we work

Claude writes all the code. The owner watches, reads it and approves it.

- Before each step, tell her in two or three plain sentences what you are about to write, which files, and why.
- Write one small step at a time, small enough to read in one go. Then stop.
- After each step, show her the files in the order she should read them, with one sentence for each saying what it does.
- Wait for her to say okay before the next step. If she says something is hard to read, rewrite it. Do not explain it to her instead.
- Before you show a step, read the code back to yourself out loud. Fix anything that does not sound like a sentence, then show her.

## How the code should read

- The owner should understand a file from top to bottom without comments and without opening another file.
- Function calls read like sentences. A view's `body` reads like a description of the screen, such as `header`, `georgie`, `nextButton`.
- Names say what something is or does, in everyday words.
- One function does one thing. If you need "and" to describe it, split it.
- The main thing comes first in a file, with the details below it.
- No clever one-liners. Two plain lines are better.

## Names

- Full words. No abbreviations except `id` and `url`.
- A function name is a verb phrase.
- A true or false name reads as a question: `isFed`, `hasFinishedIntro`, `canSave`.
- A call reads like a sentence: `schedule(reminder, for: plant)`.
- No short forms, and no vague names like `data`, `info`, `manager`, `handler`, `helper`, `util`, `temp`, `item2`.
- A type name says what it is, not how it is built.

## No shorthand

- Explicit `return` in every function, closure and computed property. The one exception is a view builder, such as `body`, where the views are listed without `return`.
- Every closure parameter is named. Never `$0`.
- No ternary inside a ternary. Prefer `if` and `else` when either side is longer than a few words.
- Write the type name, not `.init`.
- No chains of `map`, `filter` and `reduce` longer than two steps. Use a named constant for each step.
- No single letter generic names. Use `Value`, `Entity`, `Route`.
- No custom operators.
- Write the type on a constant when the right-hand side doesn't make it obvious.

## Shape

- One idea per line.
- `guard` at the top for things that stop the function. The main path is not indented.
- At most two levels of nesting. Deeper code becomes a named function.
- A function does one thing, and its name says all of it.
- A function is at most about 20 lines.
- A view `body` is at most about 30 lines. Each part becomes a small named view or a private computed view.
- A file is at most about 150 lines, with one main type, and the file has its name.
- Classes are `final`. Structs and enums by default.
- Order inside a type: properties, `init`, public functions, private functions.
- Related lines sit together, with a blank line between steps.

## Numbers and copy

- A number has a name. In `Components`, `Styles`, `Modifiers` and features, the only bare numbers are 0 and 1. Use a DesignSystem token, or a `static let` in a private enum at the top of the file when only that file needs it.
- Name a number for what it means, not what it is: `Size.tap`, `BallBounce.peak`, not `fortyFour`.
- A copy key is short, lower camel case, with dots: the owner first, then the place, then the part. `common.undo`, `error.offline`, `example.empty.title`. Never a whole sentence as the key.
- A value passed into the text comes after the key: `"error.titleTooLong \(maximum)"`.
- The full rules, the token list and where each kind of copy lives are in `swift-rules`, under "Design system and copy".

## Tests

- A test name is a sentence about behaviour: `savingTwiceUpdatesTheSameRecord`.
- Three blocks in each test: set up, act, check, with a blank line between.

## Comments

- No code comments. Clear names do that job, and the owner adds her own.
- Every Swift file starts with the standard Xcode header: file name, target name, `Created by Sindhu on <date>.` Templates leave it out, so add it to each file made from one.
- The tools version line in `Package.swift` is required and stays.

## What the script enforces

`scripts/check-style.sh` runs inside `scripts/check.sh` and fails with the file and line for:

- `$0`, `$1` or `$2`
- a line longer than 120 characters
- a Swift file over 200 lines, or a test file over 300
- part of the "don't use" list in `swift-rules`
- a bare number other than 0 and 1 in `Components`, `Styles`, `Modifiers` or a feature
- text shown to people written in a Swift file, outside `PreviewWords.swift` and tests
- `.system(size:)`, `Color(red:)` or a raw corner radius

The limits under Shape are the targets. The script's numbers are the hard stop. When a file passes its target, use `split-this-file`.

An exception needs the owner's approval and a line in the allow list at the top of the script.

Format with `xcrun swift-format format -i --recursive <folder>`.
