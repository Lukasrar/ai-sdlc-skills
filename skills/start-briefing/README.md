# start-briefing

Interviews you about a client's request and writes the briefing document. What
nobody knows yet is marked as pending, never made up.

## Example

```
/start-briefing "Cliente" notas-da-reuniao.md
```

## When to use

- A new design job arrives: logo, label, box, storefront or product line.
- You have loose meeting notes and want to see what is still missing.

## How it works

1. Reads your notes and what was saved about the client.
2. Asks the design type.
3. Asks only what is missing, a few questions at a time.
4. Saves the briefing and lists what is pending.

## What comes out

- `projects/<client>/briefing.md`, in the folder where you run the command.

Client data does not belong in a public repository. This one ignores
`/projects/`.

## Make it yours

- [`template.md`](template.md): the sections of the document.
- [`references/`](references/): the questions for each design type.

## Where it fits

First step of the design flow: briefing, debrief, design, saved context. Its
output is the input of [`start-debrief`](../start-debrief/README.md).
