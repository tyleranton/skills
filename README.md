# Skills

Agent skills I use at work and at home.

## Installation

With Git and Node.js installed, run this from the project where you want to use the skill. Pick your agent when prompted.

```sh
npx skills@latest add tyleranton/skills --skill mine-skills
```

To install for specific agents, add `-a` followed by one or more names. Add `-g` to use the skill across projects.

```sh
npx skills@latest add tyleranton/skills --skill mine-skills -a codex claude-code -g
```

Other supported agents include `github-copilot`, `gemini-cli`, `cursor`, and `opencode`. See the [Skills CLI](https://github.com/vercel-labs/skills) for the full list.

**Private repository?** If you use SSH for GitHub, replace `tyleranton/skills` with `git@github.com:tyleranton/skills.git`. You’ll need read access.

**Manual install.** Copy the entire [mine-skills folder](skills/meta/mine-skills) into your agent’s skills directory, keeping the folder name.

### Link a local checkout

To follow changes in this checkout, run the Bash script from the repository root. By default it links skills from `skills/engineering/` and `skills/meta/` into `~/.agents/skills`. Add `--with-nix` to include the Nix skills. Pass one or more directories to choose where the links go.

```sh
./scripts/link-skills.sh
./scripts/link-skills.sh --with-nix
./scripts/link-skills.sh "$HOME/.agents/skills" "$HOME/.claude/skills"
```

Use `--dry-run` before the directories to preview changes. Rerun after pulling new skills. Existing links to this checkout are skipped. Conflicting files, folders and links are preserved and reported with a nonzero exit status.
If you linked `mine-skills` before the move to `meta/`, check where the old link points. Remove only the broken symlink and rerun the script.

## Skills

### Engineering

#### [resolve-design](skills/engineering/resolve-design/SKILL.md)

Run `$resolve-design` in Codex or `/resolve-design` in Claude Code with an idea or plan. Review the most consequential proposals first. Expand comparisons to see alternatives and trade-offs. Where interactive reviews are supported, select alternatives and copy your overrides. Reply with just the changes, such as `2C, 3B`. The agent revisits dependent decisions and shows what changed.

### Meta

#### [audit-skills](skills/meta/audit-skills/SKILL.md)

Review skill instructions, invocation settings, and supporting files without changing them. Run `$audit-skills` in Codex or `/audit-skills` in Claude Code to review the repository’s `skills/` directory, or name the skills to review.

#### [mine-skills](skills/meta/mine-skills/SKILL.md)

Find recurring work worth turning into a skill. It looks at what you repeatedly ask for and what the agent keeps figuring out on its own. It recommends up to three ideas with evidence from the sessions you select.

Invoke it with `$mine-skills` in Codex or `/mine-skills` in Claude Code. By default it reviews the current conversation.

> Review the last two weeks of sessions in this project. What did you have to figure out that another agent would have to figure out again?

### Nix

Install individual skills by replacing `mine-skills` in the installation command with a name below.

- [**nix-devshell**](skills/nix/nix-devshell/SKILL.md) creates and verifies persistent development shells for projects.
- [**resolve-nix-tooling**](skills/nix/resolve-nix-tooling/SKILL.md) finds missing tools and libraries for one-off tasks without installing them globally.
- [**diagnose-nixos-app**](skills/nix/diagnose-nixos-app/SKILL.md) investigates NixOS desktop apps that crash, hang, show a black screen or fail to launch.
- [**eval-nixos-host**](skills/nix/eval-nixos-host/SKILL.md) checks NixOS host configurations, traces evaluation warnings and verifies changes without a rebuild.
