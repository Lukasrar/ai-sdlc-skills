# start-debrief

Refines a briefing into a debrief that says exactly what will be made, and asks
for your approval. No design yet.

## Example

```
/start-debrief "Cliente" respostas-do-cliente.md
```

## When to use

- A briefing is written and you need to close the scope before designing.
- The client sent new answers.

## How it works

1. Reads the briefing and any new information.
2. Finds contradictions, vague answers and pending items.
3. Separates what blocks the design from what can wait.
4. Asks you, and offers provisional assumptions for what nobody knows.
5. Saves the debrief and asks for your approval.

## What comes out

- `projects/<client>/debrief.md`: objective, deliverables, scope, acceptance
  criteria, assumptions and pending items.

## Make it yours

- [`blockers.md`](blockers.md): what each design type must have before design.
- [`template.md`](template.md): the sections of the document.

## Where it fits

Second step of the design flow. Reads the output of
[`start-briefing`](../start-briefing/README.md) and feeds
[`start-design`](../start-design/README.md).
