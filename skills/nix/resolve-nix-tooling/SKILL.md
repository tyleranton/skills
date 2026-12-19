---
name: resolve-nix-tooling
description: Resolve missing or incompatible commands, runtimes, and libraries on NixOS. Use before choosing temporary tools.
---

1. For project work, use the documented environment. Run commands through an already approved `.envrc` with `direnv exec . <command>` or a trusted dev shell with `nix develop --no-write-lock-file -c <command>`.
2. Check `command -v` and the required version or imports. Treat application-bundled runtimes as private to that app.
3. For incidental tools, group packages in one temporary shell. Prefer cached binaries, e.g. `nix shell --max-jobs 0 nixpkgs#python3 nixpkgs#jq -c python3 script.py`. For Python libraries, use `python3.withPackages` to keep the interpreter and modules compatible.
4. Verify the required operation inside that environment and reuse it for related commands. Keep temporary tooling out of profiles, system configuration, and project files.
