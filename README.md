# ai-sdlc-skills

Small skills for AI coding agents, one job each. They are written for Claude Code first and kept in plain Markdown so other agents can follow them too.

## Skills

| Skill | What it does | Example |
|---|---|---|
| [`teach-me`](skills/teach-me/README.md) | Teaches one concept from zero, as a short visual HTML lesson with diagrams and a quiz. | [`/teach-me what is gRPC and why use it?`](skills/teach-me/examples/grpc.html) |
| [`start-context`](skills/start-context/README.md) | Reads a repository and writes the context future sessions start with: a short `CLAUDE.md` and `docs/context/`. | [This repository](skills/start-context/examples/ai-sdlc-skills.md) |

A skill is listed here only after it has been run on a real example, which is kept in its `examples/` folder.

## Install

```sh
git clone https://github.com/Lukasrar/ai-sdlc-skills
cd ai-sdlc-skills
scripts/install.sh
```

Then open Claude Code and type `/teach-me <topic>`. See [docs/install.md](docs/install.md) for installing a single skill, updating and removing.

## Write a new skill

Copy [`templates/skill-template`](templates/skill-template) and follow [docs/conventions.md](docs/conventions.md).

## License

[MIT](LICENSE)
