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

**Manual install.** Copy the entire [mine-skills folder](skills/mine-skills) into your agent’s skills directory, keeping the folder name. If you maintain a local checkout, you can symlink the folder instead to follow changes as you pull.

## Skills

### [mine-skills](skills/mine-skills/SKILL.md)

Find recurring work worth turning into a skill. It looks at what you repeatedly ask for and what the agent keeps figuring out on its own. It recommends up to three ideas with evidence from the sessions you select.

Invoke it with `$mine-skills` in Codex or `/mine-skills` in Claude Code. By default it reviews the current conversation.

> Review the last two weeks of sessions in this project. What did you have to figure out that another agent would have to figure out again?
