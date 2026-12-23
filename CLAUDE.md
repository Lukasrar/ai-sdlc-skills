# ai-sdlc-skills

A public, personal collection of small skills for AI coding agents.

## Layout

- `skills/<name>/`: one folder per skill (`SKILL.md`, `README.md`, `examples/`).
- `templates/skill-template/`: the starting point for a new skill.
- `docs/conventions.md`: how a skill is written. Read it before creating or changing one.
- `scripts/install.sh`: links the skills into `~/.claude/skills`.

## Rules

- Talk to the maintainer in Portuguese. Write skill instructions in English. Examples may be in either.
- Work one step at a time: show the plan and the file tree, wait for approval, then make a small diff.
- Never commit or push unless asked. End each step by suggesting a commit message.
- One skill, one job. If a skill grows a second job, split it.
- A skill enters the README catalogue only after a run on a real example, saved in its `examples/`.
- No secrets, personal data or company-internal content. Everything here is public.
- Justify any new dependency before adding it. Prefer Markdown and shell.
- Technical claims in study or documentation skills need a primary source read during the run.
- Before calling something done, check the README links, the skill frontmatter and a real run.
