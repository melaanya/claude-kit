# claude-kit

My personal setup for Claude Code: always-on rules and reusable skills.

## Layout

```
claude.md        rules that apply in every project
skills/<name>/   one skill per folder, each with a SKILL.md
```

## Install

```bash
git clone git@github.com:melaanya/claude-kit.git ~/claude-kit
~/claude-kit/install.sh
```

`install.sh` symlinks `claude.md` to `~/.claude/CLAUDE.md` and each skill into
`~/.claude/skills/`. Edits in the repo apply right away.
A real `~/.claude/CLAUDE.md` is moved to `CLAUDE.md.bak.<timestamp>` first.
The script is safe to run again after you add a skill.

## Skills

| Skill | Use it when |
|-------|-------------|
| threshold-selection | tuning score thresholds from a grid search |
| model-comparison | checking that a new model is really better |
| count-gap-analysis | model counts differ from field ground truth |
| pr-hygiene | a branch is done and needs checks before the PR |
