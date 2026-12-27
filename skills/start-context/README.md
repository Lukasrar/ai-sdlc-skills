# start-context

Reads a repository and writes the context that future sessions start with, so
Claude does not have to rediscover the project every time.

## Example

```
/start-context "Internal billing tool. Never edit old migrations."
```

A real run, with its input and output: [this repository](examples/ai-sdlc-skills.md).

## When to use

- A repository has no `CLAUDE.md`, or it is out of date.
- You know things about the project that the code does not show.

## How it works

1. Reads the existing context, your extra information and the repository.
2. Asks only what it cannot find.
3. Shows the files or the diff and waits for your confirmation.
4. Saves and checks the cited paths and commands.

## What comes out

- `CLAUDE.md`: short, loaded in every session.
- `docs/context/`: overview, architecture and development, read when a task
  needs them.

## Make it yours

- [`template.md`](template.md): the sections of each file.

## Where it fits

Stands alone. Run it again when the project changes: it updates what exists
instead of starting over. For a client's context in the design flow, use
[`start-handoff`](../start-handoff/README.md).
