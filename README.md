# Skills

Agent skills I use at work and at home.

## Installation

Choose your skills and agent interactively with the [Skills CLI](https://github.com/vercel-labs/skills).

```sh
npx skills add tyleranton/skills
```

Or choose your agent directly.

| Agent | Command |
| --- | --- |
| Claude Code | `npx skills add tyleranton/skills -a claude-code` |
| Codex | `npx skills add tyleranton/skills -a codex` |
| Cursor | `npx skills add tyleranton/skills -a cursor` |
| Gemini CLI | `npx skills add tyleranton/skills -a gemini-cli` |
| GitHub Copilot | `npx skills add tyleranton/skills -a github-copilot` |
| OpenCode | `npx skills add tyleranton/skills -a opencode` |

## Skills

### Engineering

- [**resolve-design**](skills/engineering/resolve-design/SKILL.md) turns an idea or plan into prioritized design recommendations with alternatives and trade-offs.
- [**simplify**](skills/engineering/simplify/SKILL.md) simplifies completed work and fixes implementation shortcuts.

### Meta

- [**audit-skills**](skills/meta/audit-skills/SKILL.md) reviews skill instructions, invocation settings and supporting files without modifying them.
- [**mine-skills**](skills/meta/mine-skills/SKILL.md) finds recurring tasks in past conversations and suggests skills to automate them.

### Nix

- [**nix-devshell**](skills/nix/nix-devshell/SKILL.md) creates and verifies persistent development shells for projects.
- [**resolve-nix-tooling**](skills/nix/resolve-nix-tooling/SKILL.md) finds missing tools and libraries for one-off tasks without installing them globally.
- [**diagnose-nixos-app**](skills/nix/diagnose-nixos-app/SKILL.md) investigates NixOS desktop apps that crash, hang, show a black screen or fail to launch.
- [**eval-nixos-host**](skills/nix/eval-nixos-host/SKILL.md) checks NixOS host configurations, traces evaluation warnings and verifies changes without a rebuild.
