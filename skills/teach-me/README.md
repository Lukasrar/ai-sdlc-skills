# teach-me

Teaches one concept in plain words, with humor and an everyday analogy. The result is a short HTML lesson that starts from a real problem and only then gives the technical name.

## Example

```txt
/teach-me o que é gRPC e por que usar?
```

Result: [examples/grpc.html](examples/grpc.html), in Portuguese because the question was. Download it and open it in a browser, since GitHub shows only the code.

## When to use

- You found a technology you have never used and want the idea before the documentation.
- You read an explanation and it needed another explanation.
- You want to be able to explain something in your own words.

For a quick fact in the middle of other work, just ask the agent directly.

## How it works

1. Picks one concept. If you ask for too much at once, it suggests an order.
2. Reads primary sources, such as the official docs, before teaching.
3. Finds one realistic example and one everyday analogy.
4. Writes the lesson: a short story, what goes wrong in it, the analogy and where it fails, the technical name, when to use it and when not to.
5. Ends with three questions so you can test yourself.

It stays short. Ask to go deeper on a part and it adds a section to the same lesson.

## What comes out

`./lessons/<slug>.html`: one file, no internet needed to read it, light and dark themes.

## Make it yours

- [`style.md`](style.md): voice, amount of humor, where the analogies come from, length.
- [`template.html`](template.html): colours and fonts, in the variables at the top.

## Where it fits

It works on its own. It is the first skill in this repo, so there is no pipeline yet.

The path from a real problem to the technical name was inspired by [`lesson`](https://github.com/YudiG12/ganeko-skills/tree/main/skills/beta/lesson), by Yudi Ganeko. The text, template and look here are original.
