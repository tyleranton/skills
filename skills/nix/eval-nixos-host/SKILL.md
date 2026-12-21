---
name: eval-nixos-host
description: Evaluate a NixOS host configuration without building it. Use when checking a host before a rebuild, diagnosing NixOS evaluation warnings or errors, or verifying a host configuration change.
---

## Select the target

Trace the requested host from the repository's entry point to its modules and nixpkgs input. Hosts in one flake can use different revisions. Resolve an ambiguous target before evaluating.

Record existing changes, including the lockfile. For a Git-backed flake, check that Git tracks newly referenced files. If the flake omits an untracked file, report the missing path and preserve the user's staging.

## Evaluate

Use the project's Nix tooling. Force the host's `config.system.build.toplevel.drvPath` so system assertions and warnings surface even when an individual option evaluates successfully.

For a flake with `nix-command` and `flakes` available, run from the flake root with `host` set to the configuration name. Add any relevant non-secret option values to the result in the same pass.

```sh
nix eval --offline --no-update-lock-file --no-write-lock-file \
  --option allow-import-from-derivation false --json \
  ".#nixosConfigurations.\"${host}\".config" \
  --apply 'c: { inherit (c) warnings; toplevel = c.system.build.toplevel.drvPath; }'
```

For other layouts, use the project's evaluation entry point with the same target and build restriction. If no such path is available, report what blocks evaluation. Keep input updates, builds, activation and live checks separate unless requested.

`--offline` disables substituters and reuses cached downloads. Missing inputs can still trigger network requests. If network access is forbidden, use a network-restricted environment or stop before fetching. If a lock change or import from derivation is required, report the blocker and preserve the evaluation boundary.

## Interpret and verify

- Read stderr as well as `config.warnings`. Separate checkout and tool messages from host diagnostics. Trace failures to the defining expression, adding `--show-trace` only when needed.
- For deprecations, check the replacement and defaults in the module revision the host uses. Group related warnings by cause and point to the local definitions. For diagnosis alone, report the findings and stop before editing.
- For an authorized fix, compare the affected values before and after, including dependent settings such as a proxy target or service environment. Repeat the same host evaluation and account for remaining or new warnings.
- When preserving behavior, compare the top-level derivation paths with other inputs held constant. Matching paths establish the same system derivation. For a difference, inspect the affected settings before attributing it to the edit.

Report the host, evaluation result, relevant evidence and any limits. Evaluation alone leaves build success and runtime behavior unverified.
