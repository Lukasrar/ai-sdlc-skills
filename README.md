# ai-sdlc-skills

Small skills for AI coding agents, one job each. They are written for Claude Code first and kept in plain Markdown so other agents can follow them too.

## Skills

| Skill | What it does | Example |
|---|---|---|
| [`teach-me`](skills/teach-me/README.md) | Teaches one concept in plain words, with a funny everyday analogy, as a short HTML lesson. | [`/teach-me o que é gRPC e por que usar?`](skills/teach-me/examples/grpc.html) |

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
