# start-design

Draws the artwork of an approved debrief, as SVG files you can keep editing.
Covers labels for now.

## Example

```
/start-design "Cliente"
```

## When to use

- The debrief is approved and it is time to see the piece.
- You want changes to a design it made before.

## How it works

1. Reads the approved debrief and the client's files.
2. Says what is missing and whether the result will be a draft.
3. Looks at photos of the reference products, when you name a reference.
4. Proposes 2 or 3 directions and waits for your choice.
5. Draws it, looks at it and checks the acceptance criteria.

## What comes out

- `projects/<client>/design/v<n>/`: one SVG per piece, a preview page and notes.

Logos, mandatory texts and barcodes it does not have appear as marked
placeholders.

## Make it yours

- [`references/rotulo.md`](references/rotulo.md): sizes, margins and composition.

## Where it fits

Third step of the design flow. Reads the output of
[`start-debrief`](../start-debrief/README.md) and feeds
[`start-handoff`](../start-handoff/README.md).
