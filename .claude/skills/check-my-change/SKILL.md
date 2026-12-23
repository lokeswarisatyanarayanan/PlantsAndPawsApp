---
name: check-my-change
description: Reviews the current change against this project's rules and changes nothing. Use when I say review, check, check my change, before I commit, or is this right.
---

# Check my change

The rules are in `swift-rules` and `readable-swift`. Read both now, including "Design system and copy" in `swift-rules`. This skill only says what to look at and how to report it.

## Steps

1. **Run `scripts/check.sh`** and report the result: passed, or the step that failed with its output.
2. **Find the changed files** with `git status` and `git diff`, including new files that are not tracked yet.
3. **Read every changed file in full** against both rule skills, not only the changed lines.
4. **Architecture checks**, against `swift-rules`:
   - logic in a view
   - formatting, filtering or sorting in `body`
   - a feature importing another feature or Data
   - SwiftData outside Storage
   - new behaviour with no test, or a bug fix with no test
   - a raw colour, size, font or spacing value where a design system piece exists
   - a bare number other than 0 and 1 in `Components`, `Styles`, `Modifiers` or a feature
   - text shown to people written in a Swift file, or a whole sentence used as a copy key
   - copy that is already in another `Localizable.xcstrings`, such as a feature adding its own Cancel
   - two values for the same idea, such as two fades for off or two scales for pressed
   - a private view in a feature that copies something DesignSystem already has
   - invented preview words, or preview words outside `PreviewWords.swift`
   - a singleton, or a dependency that did not arrive through `init`
   - a force unwrap
   - anything on the "don't use" list
   - anything on the "stop and ask first" list that was done without asking
   - code comments added on the owner's behalf
5. **Readability checks**, against `readable-swift`:
   - read each changed function call out loud as a sentence, and suggest a better name where it doesn't read like one
   - a function, a `body` or a file over its limit under Shape
   - nesting deeper than the limit
   - anything under No shorthand
   - a test that isn't named as a sentence, or isn't in three blocks
6. **Report in three groups**, in this order:
   - **Breaks a rule**
   - **Risky**: follows the rules but could go wrong, such as state changed after an `await`, or a failure path with no test
   - **Fine but could be simpler**

   For each finding give the file and line, the rule it comes from, and the smallest fix. If a group is empty, say so.
7. **Change nothing** unless the owner says so. When she does, fix only the findings she picked, then run `scripts/check.sh` again.
