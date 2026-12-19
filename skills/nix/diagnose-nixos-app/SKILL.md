---
name: diagnose-nixos-app
description: Diagnose desktop application failures on NixOS. Use when an installed app fails to launch, crashes, hangs, or renders incorrectly.
---

## Diagnose

1. **Locate the failure.** Start read-only. Preserve a live hang. Identify the failing action, when it failed and the last known working state. Trace the actual entry point (desktop `Exec` or command) through wrappers and symlinks to the first failing component. A working launcher can still start a broken child.
2. **Test the leading explanation.** Choose the smallest check that distinguishes it from a plausible alternative. Treat the evidence below as examples. Check host visibility before interpreting empty sandbox results. Stop gathering evidence once the failing component and cause are established.
3. **Report and stop for diagnosis requests.** Give the cause, supporting evidence and smallest corrective action. Separate hypotheses from confirmed findings. If inconclusive, state what remains unknown and the next check that would distinguish the alternatives. Redact private arguments and log data.

## Evidence

- **Package or runtime.** Check the exact executable, bundled module or library named in the error. Compare paths and versions against the last working wrapper or generation.
- **System generation.** Compare `/run/booted-system` and `/run/current-system`. Different targets alone do not establish a regression. Before recommending a reboot, verify that the intended boot entry addresses the observed mismatch.
- **Graphics.** Identify the GPU, loaded kernel driver and userspace libraries the failing process actually uses. Check app and kernel logs for incompatibilities. Use the driver’s compatibility rules to interpret version differences.
- **App or desktop.** Identify the active desktop session and the affected window’s display protocol. Use the window manager’s inspection tools where available. Correlate the process and failure time with app logs, `journalctl --user -b`, crash records or compositor events. For simultaneous failures, check shared display and graphics dependencies. Wake timing alone is inconclusive.

## Authorized repairs

Stay within the requested scope. Rebuilds, activation, restarts and reboots require explicit authorization. Preserve unrelated desktop behavior. Change one variable at a time and preserve a way back.

Repeat the original action through the normal entry point. Verify the window, input response and affected feature, including any failing child. A PID or zero exit code alone is insufficient. Distinguish a workaround from a lasting fix and report untested behavior.
