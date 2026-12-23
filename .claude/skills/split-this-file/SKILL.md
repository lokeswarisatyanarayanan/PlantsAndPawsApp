---
name: split-this-file
description: Splits a long Swift file into smaller ones without changing what it does. Use when I say this is too long, split this, or tidy this, or when a file goes over the limits in readable-swift.
---

# Split this file

The limits are in `readable-swift`. Where the new files belong is in `swift-rules`. This skill only gives the order of work.

## Steps

1. **Say what the file does.** Read the whole file. List the jobs it is doing as a short list, one line each, with the line count of each job.
2. **Propose the split.** For each new file give its name, its folder, and which types and functions move into it. Each file gets one main type and takes that type's name. Then stop and wait for a yes.
3. **Move the code.** Move it as it is. Do not change behaviour, do not rewrite logic, and do not rename anything public unless the owner agreed to that name. Something `private` that is now shared between two files in the same target loses `private` and nothing more.
4. **Keep the tests with the code.** When a test file passes its own limit, split it the same way, one suite per file.
5. **Run `scripts/check.sh`.** Fix what it reports. If a fix would change behaviour, stop and ask.
6. **Report.** Give a table of what moved where, with the old and new line counts, and anything left that still breaks a limit.

## Common splits in this project

- A view with a long `body`: each part becomes a private function or computed view in the same file first. Only when the file is still too long does a part become its own small view in its own file, as `ExampleRow` is separate from `ExampleView`.
- A view model with a long function: each step becomes a private function with a verb phrase name. The file stays whole.
- A view model file that declares its action, state or alert: each moves to its own file, as `ExampleAction.swift`, `ExampleViewState.swift` and `ExampleAlert.swift` are.
- A design system file: the previews stay with the piece they show.
