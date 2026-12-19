---
name: diagnose-desktop-app
description: Diagnose desktop app failures on NixOS. Use when an installed app won't launch, crashes, shows a black screen, or stops responding.
---

Start read-only. For a diagnosis request, report the cause, evidence and smallest next step. Keep repairs within the user's request. Rebuilds, activation, restarts and reboots need explicit authorization.

1. **Locate the failure.** Preserve a live hang. Record the failing action, time and last working state. Follow the actual launch path from the desktop entry's `Exec` or shell command through wrappers and symlinks to the running binary and any failing child. Compare versions and paths, especially after a self-update.
2. **Correlate evidence.** Match the process and time to app logs, `journalctl --user -b`, kernel messages and relevant crash records. On Niri, match windows with `niri msg --json windows`. Check host visibility before treating empty sandbox results as evidence. Redact private arguments and log data.
3. **Choose the check that separates likely causes.**
   - **Launch or crash** — Check the referenced file, bundled modules and runtime libraries. Compare the same launcher in a known-good generation or the last working wrapper. A working launcher can still start a broken child.
   - **Black screen or graphics errors after a rebuild** — Compare `/run/booted-system` and `/run/current-system`. Different generations alone prove little. For NVIDIA, match the loaded module in `/proc/driver/nvidia/version` to the client version in the kernel log. Before recommending a reboot, confirm the intended boot entry contains a matching driver.
   - **Freeze after idle or wake** — Correlate display transitions with app and compositor logs. If several apps hang, check whether they share XWayland or a GPU path. Preserve monitor sleep. Treat timing alone as a lead.
4. **Verify the original action.** For an authorized repair, change one variable at a time and preserve a way back. Repeat the failing action through the normal entry point. Check the window, input response and affected feature. A PID or successful exit alone is insufficient. Distinguish a temporary workaround from a lasting fix and state what remains untested.
