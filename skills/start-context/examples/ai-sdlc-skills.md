# Example: this repository

A real run of `start-context` on a clone of this repository, which already had a
hand-written `CLAUDE.md`.

## Input

```
/start-context "The start-* skills form a design flow, except start-context, which only reads a repository. Client work in projects/ must never be committed."
```

The skill asked nothing: the repository and the text above were enough.

## Output

Two files, shown and confirmed before saving. `overview.md` and
`development.md` were not created, because they would only repeat `README.md`
and `docs/`. The install command was run with `CLAUDE_SKILLS_DIR` pointing to a
temporary folder.

### `CLAUDE.md` (additions; the existing text did not change)

```diff
diff --git a/CLAUDE.md b/CLAUDE.md
index 4a16a21..219eecc 100644
--- a/CLAUDE.md
+++ b/CLAUDE.md
@@ -20,3 +20,21 @@ A public, personal collection of small skills for AI coding agents.
 - Justify any new dependency before adding it. Prefer Markdown and shell.
 - Technical claims in study or documentation skills need a primary source read during the run.
 - Before calling something done, check the README links, the skill frontmatter and a real run.
+
+## Commands
+
+- `scripts/install.sh [skill ...]`: links every skill, or the named ones, into `~/.claude/skills` (`CLAUDE_SKILLS_DIR` overrides the destination). It never overwrites what is there.
+
+There is no build step or automated test.
+
+## Skills
+
+- Design flow, in order: `start-briefing`, `start-debrief`, `start-design`, `start-handoff`.
+- On their own: `teach-me` (lessons), `start-context` (repository context; not part of the design flow despite the prefix).
+- Never commit `projects/` or `lessons/`: they are output, and `projects/` holds client work.
+
+## Read when needed
+
+- [Architecture](docs/context/architecture.md): before changing a design-flow skill or a file one skill hands to another.
+- [Conventions](docs/conventions.md): before creating or changing a skill.
+- [Install](docs/install.md): before changing how skills are linked.
```

### `docs/context/architecture.md` (new)

````markdown
# Architecture

## Components

- **Skills** (`skills/<name>/`): `SKILL.md` is what the agent follows, `README.md` is what a person reads. Questions, templates and style sit in separate files.
- **Skill template** (`templates/skill-template/`): copied to start a skill.
- **Installer** (`scripts/install.sh`): symlinks each folder that has a `SKILL.md`.

## Design flow

Skills connect through files in `projects/<client>/`, relative to the directory where they run.

| Step | Skill | Reads | Writes |
|---|---|---|---|
| 1 | `start-briefing` | notes, `context.md` | `briefing.md` |
| 2 | `start-debrief` | `briefing.md`, `context.md` | `debrief.md` |
| 3 | `start-design` | approved `debrief.md`, client files | `design/v<n>/` |
| 4 | `start-handoff` | briefing, debrief, design notes, feedback | `context.md` |

- `start-design` stops unless the debrief status is `Aprovado`. It covers labels only.
- `context.md` feeds the next job's briefing.
- The design type lists live in `skills/start-briefing/references/`; what blocks each type is in `skills/start-debrief/blockers.md`.

## Standalone skills

- `teach-me`: writes `./lessons/<slug>.html` from `skills/teach-me/template.html`, following `skills/teach-me/style.md`.
- `start-context`: writes `CLAUDE.md` and `docs/context/` in the repository where it runs.

## Pending

- Only `teach-me` has a saved example and a row in the `README.md` catalogue.
````
