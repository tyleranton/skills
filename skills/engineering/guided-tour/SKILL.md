---
name: guided-tour
description: Explore live files in Neovim with a self-paced, annotated walkthrough.
disable-model-invocation: true
---

Answer the reader’s question by following one concrete example through the files. Use their example when available. For onboarding, pick a likely first task.

## Trace the example

- **Behavior.** Follow an action to its visible result, including deferred work. If a handler sets a flag, find what reads it and when.
- **Configuration.** Follow a setting through defaults and overrides to its use. Distinguish declared values from verified runtime values.
- **Decisions.** Connect the original constraint and trade-off to a consequence the reader faces today. Check for superseding guidance.
- **Instructions.** Show which conditions change the next step and how to recognize completion.

For a change, compare the same example before and after. For a failure, connect the first divergence from expected behavior to the symptom.

## Write the walkthrough

Start where the reader recognizes the example. Let each stop answer a question raised by the previous one. End with the answer to the original question.

In one or two short sentences, explain what the highlighted line means for this example. Carry names and values forward. Label illustrative details and flag gaps in the evidence.

For example, this guard in [locations.lua](scripts/locations.lua) explains what happens when the reader explores nearby lines.

```lua
if item.lnum ~= fn.line(".") then return end
```

> Moving off this line hides the note but keeps your place. Move back and the note reappears.

Read the annotations alongside the highlighted lines in order. Verify each claim, fill unexplained jumps and remove stops the explanation can do without.

## Present the tour

Save the stops in reading order as a JSON array in a private temporary file outside the checkout. Each stop has an absolute `filename`, one-based `lnum`, optional one-based byte `col` and one line of plain `text`. Merge consecutive stops on the same line.

Run [the launcher](scripts/tour.lua) from the project environment. It verifies the tour and selects a terminal automatically.

```sh
nvim -l <skill-dir>/scripts/tour.lua <file>
```

- **Verification only.** Insert `--check` before the file.
- **Requested terminal.** Confirm availability and append `--` followed by its launch command and arguments.
- **Requested Neovim session.** Check the annotations against unsaved edits first. Insert `--server <address>` before the file.

Preserve the reader’s files and configuration. If the launcher prints a fallback command, keep the JSON file available until the tour opens. Remove it after launch.

Introduce the example and let the reader advance. Explain that `f` goes back and `d` goes forward, temporarily replacing find and delete. Give the applicable exit command, `:q` for a fresh editor or `:tabclose` for an existing session. Answer questions in place.
