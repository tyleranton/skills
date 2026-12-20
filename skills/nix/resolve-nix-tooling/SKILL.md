---
name: resolve-nix-tooling
description: Resolve development tooling on NixOS. Use when a development task requires a missing, incompatible, or temporary toolchain or dependency.
---

1. Check project configuration and documentation for the intended development environment. Enter it only when its prerequisites are available and required approvals are in place. Otherwise, start with the current environment.
2. Check which executable resolves, where it comes from, and whether its version and required imports satisfy the task.
3. Prefer the project's existing tooling. For unmet needs, choose a temporary environment supported by the available tools, enabled Nix features and package sources. Group related dependencies and keep interpreters and libraries compatible.
4. Verify the required operation in that environment and reuse it for related commands.

Keep incidental tooling out of global profiles, system configuration and project files. If no suitable environment is available, report the blocker and the smallest change needed to proceed.
