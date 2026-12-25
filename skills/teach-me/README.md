# teach-me

Teaches one concept to someone who knows nothing about it, so they can explain it afterwards. The result is a short visual HTML lesson: numbered steps from a real problem to the technical name, diagrams, a clickable quiz and a short answer to repeat.

## Example

```txt
/teach-me what is gRPC and why use it?
```

Result: [examples/grpc.html](examples/grpc.html). The lesson comes in the language of the question. Download it and open it in a browser, since GitHub shows only the code.

## When to use

- You know a sentence such as "Node is single-threaded" but cannot explain it.
- You found a technology you have never used and want the idea before the documentation.
- You read an explanation and it needed another explanation.

For a quick fact in the middle of other work, just ask the agent directly.

## How it works

1. Picks one idea. Neighbouring subjects are offered as next lessons.
2. Reads primary sources, such as the official docs, before teaching.
3. Lists what you do not know yet and explains it before using it.
4. Writes the lesson: a map, then steps from a real scenario to what breaks, why, the technical name and how it solves it, with diagrams.
5. Ends with a quiz, one question to answer in your own words, the sources and a few sentences you can repeat.

It stays short. Ask to go deeper on a part and it adds steps to the same lesson.

## What comes out

`./lessons/<slug>.html`: one file in a dark theme that prints light. It loads its fonts from Google Fonts and falls back to system fonts without a network.

## Make it yours

- [`style.md`](style.md): who the reader is, language, voice and look.
- [`template.html`](template.html): colours and fonts, in the variables at the top.

The look follows [lukasrar.github.io](https://github.com/Lukasrar/lukasrar.github.io).

## Where it fits

It works on its own. It is the first skill in this repo, so there is no pipeline yet.

The numbered steps, the map, the diagrams, the clickable check and the path from a real problem to the technical name come from [`lesson`](https://github.com/YudiG12/ganeko-skills/tree/main/skills/beta/lesson), by Yudi Ganeko. The text and template here are written for this repo.
