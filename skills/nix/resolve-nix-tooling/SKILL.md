---
name: resolve-nix-tooling
description: Resolve development tooling on NixOS. Use when a command, runtime, or library is missing, incompatible, or needed temporarily.
---

1. For project work, use the documented environment. Run commands through an already approved `.envrc` with `direnv exec . <command>` or a trusted dev shell with `nix develop --no-write-lock-file -c <command>`.
2. Use `command -v` to check which executable the environment selects. Verify its origin, version and required imports before relying on it.
3. For incidental tools, group packages in one temporary shell. For example, `nix shell nixpkgs#python3 nixpkgs#jq -c python3 script.py`. For Python libraries, use `python3.withPackages` to keep the interpreter and modules compatible.
4. Verify the required operation inside that environment and reuse it for related commands. Keep temporary tooling out of profiles, system configuration, and project files.
