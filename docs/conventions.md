# Conventions

## One skill, one job

If you need "and" to describe the job, it is probably two skills. Skills connect through files: the output of one can be the input of the next.

## Files

```
skills/<name>/
├── SKILL.md       # what the agent follows
├── README.md      # what a person reads
├── style.md       # optional: what the user is meant to edit
├── references/    # optional: material the agent reads only when needed
├── scripts/       # optional
└── examples/      # a real input and its real output
```

## SKILL.md

Written in English. Frontmatter:

- `name`: short kebab-case, the same as the folder.
- `description`: what the skill does and when to use it. The agent reads this to decide whether to load the skill.
- `argument-hint`: optional, shown while typing the command.

Body, in this order:

1. **Goal**, in one sentence.
2. **Inputs**, and what to do when something is missing.
3. **Workflow**, in numbered steps.
4. **Output**: files, format and where they are saved.
5. **Guardrails**: what never to do.
6. **Checklist** to pass before saying it is done.

## README.md

One short page, in this order: what it does, example, when to use, how it works, what comes out, make it yours, where it fits.

## Before adding a skill to the catalogue

- Run it on a real request and keep the output in `examples/`.
- Check that `name` matches the folder and that every link opens.
- Check that nothing in it is secret, personal or internal to a company.
- Add its row to the table in the root `README.md`.
