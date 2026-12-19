# Skills

A collection of agent skills I use at work and at home. I keep portable skills under `skills/workflow/` and machine-specific ones under `skills/personal/`.

## Workflow

[**mine-skills**](skills/workflow/mine-skills/SKILL.md) reviews conversations and tool traces for work worth turning into a skill. It looks for both repeated requests and procedures the agent keeps rediscovering.

> `$mine-skills` Review this session for skill opportunities. What did you have to figure out that another agent would have to figure out again?

## Personal

[**nix-devshell**](skills/personal/nix-devshell/SKILL.md) creates or updates a project’s Nix development shell and checks it against the project’s build or test commands.

[**resolve-nix-tooling**](skills/personal/resolve-nix-tooling/SKILL.md) finds a suitable project environment or temporary Nix shell when a command, runtime, or library is missing on my machine.

## Install for Codex

From the repository root, link the individual skill you want. For example, on a new machine with no existing copy of `mine-skills`, run

```sh
mkdir -p "$HOME/.agents/skills"
test ! -e "$HOME/.agents/skills/mine-skills" && ln -s "$PWD/skills/workflow/mine-skills" "$HOME/.agents/skills/mine-skills"
```

The link follows changes in this checkout. Leave `skills/personal/` out of a work setup.
