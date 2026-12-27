# start-handoff

Saves what was confirmed about a client, so the next job does not start from
zero.

## Example

```
/start-handoff "Cliente" retorno-do-cliente.md
```

## When to use

- A job ended or the client answered.
- Something about the client changed.

## How it works

1. Reads the briefing, the debrief, the design notes and the saved context.
2. Asks what was chosen, approved and rejected.
3. Shows what will be saved and waits for your confirmation.

## What comes out

- `projects/<client>/context.md`: business, audience, brand, preferences,
  production, job history and open items, each fact with its source and date.

## Make it yours

- [`template.md`](template.md): the sections of the document.

## Where it fits

Last step of the design flow, after
[`start-design`](../start-design/README.md). The next
[`start-briefing`](../start-briefing/README.md) reads what it saves.
