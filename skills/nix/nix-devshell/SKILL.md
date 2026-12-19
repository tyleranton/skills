---
name: nix-devshell
description: Create or update a project's persistent Nix flake development shell. Use when bootstrapping a repo or making its build and test tools reproducible.
---

Read the project's development commands, CI, manifests, version pins and lockfiles. Check existing Nix files and `.envrc`. Keep one-off tools out of the project shell.

## Design

- Preserve existing inputs, outputs, supported systems and shell conventions. For a new flake, start with nixpkgs and `mkShell` with `packages`. Add inputs only for a concrete requirement.
- Match declared toolchains and package managers. Let the project's package managers own application dependencies. Include native libraries and tools required by the development commands.
- Organize shells around the project’s development workflows. Keep direnv approval with the user.

## Verify

Before evaluating a Git-backed flake, check that Git tracks `flake.nix` and the local files it references. Untracked files can be missing from the flake source even when present on disk. Check source visibility before changing Nix expressions. Preserve existing staging and leave unrelated files untouched.

Run a representative build or test for each affected toolchain through `nix develop -c` or the project's named shell. Exercise the dependency that motivated the change. A version check alone is insufficient.

Review the diff for lost outputs and unrelated lockfile changes. Report the entry command, what passed and what remains unverified.
