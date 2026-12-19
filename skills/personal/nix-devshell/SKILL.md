---
name: nix-devshell
description: Create or update a project's persistent Nix flake development shell. Use when bootstrapping a repo or making its build and test tools reproducible.
---

Read the project's development commands, CI, manifests, version pins and lockfiles. Check existing Nix files and `.envrc`. For one-off tooling, use `resolve-nix-tooling`.

## Design

- Preserve existing inputs, outputs, supported systems and shell conventions. For a new flake, start with nixpkgs and `mkShell` with `packages`. Add inputs only for a concrete requirement.
- Match declared toolchains and package managers. Let the project's package managers own application dependencies. Include native libraries and tools required by the development commands.
- Share one shell across languages unless requirements conflict. Keep direnv approval with the user.

## Verify

Run a representative build or test for each affected toolchain through `nix develop -c` or the project's named shell. Exercise the dependency that motivated the change. A version check alone is insufficient.

Review the diff and untracked files for missing flake inputs, lost outputs and unrelated lockfile changes. Report the entry command, what passed and what remains unverified.
