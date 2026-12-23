# Install

Claude Code loads personal skills from `~/.claude/skills/<name>/`. The install script puts a symlink there for each skill in this repo, so your clone stays the single copy.

```sh
scripts/install.sh            # every skill
scripts/install.sh teach-me   # only this one
```

Type `/teach-me <topic>` in Claude Code to check that it worked. If the skill does not show up, run `/reload-skills`.

**Update:** run `git pull` in the clone. The links already point to the new files.

**Remove:** delete the link, for example `rm ~/.claude/skills/teach-me`. The clone is not touched.

**If the script skips a skill:** something with that name already exists in the destination. The script never overwrites it. Move or delete it yourself, then run the script again.

**Another location:** set `CLAUDE_SKILLS_DIR` to link the skills somewhere else.

**Other agents:** point the agent to the skill's `SKILL.md` and ask it to follow the file. The steps are plain Markdown.
