---
name: start-briefing
description: Interviews the designer about a client's request and writes the briefing document, the first step of the design flow. Covers logo, label, box, storefront and full product line. Use when the user wants to start a briefing, open a new design job or organise notes from a client meeting. Not for refining an existing briefing or for creating artwork.
argument-hint: "[client] [file with notes]"
---

# Start briefing

## Goal

Turn what is known about a design request into one briefing document with no
invented answers.

## Inputs

- **Client name**: from `$ARGUMENTS`. If it is missing, ask for it first.
- **Notes** (optional): a file or pasted text, such as meeting notes or a
  message from the client.
- **Saved context** (optional): `projects/<client>/context.md`.
- **Existing briefing** (optional): `projects/<client>/briefing.md`.

The person answering is the designer, who speaks for the client. Talk and
write in their language; use Portuguese when nothing shows which one it is.

`<client>` is the client's name in kebab-case, without accents.

## Workflow

1. **Read what exists.** Read the notes, the saved context and the existing
   briefing. If a briefing exists, ask whether to update it or start a new one.
2. **Ask the design type**, unless the sources already say it. More than one
   may be chosen: logo, label, box, storefront, full product line.
3. **Open only the references for those types**:
   - logo: [references/logomarca.md](references/logomarca.md)
   - label: [references/rotulo.md](references/rotulo.md)
   - box: [references/caixa.md](references/caixa.md)
   - storefront: [references/fachada.md](references/fachada.md)
   - full product line: [references/linha-de-produto.md](references/linha-de-produto.md)

   Any other type: say there is no specific question list for it, and go on
   with the common questions.
4. **Fill in what is already answered** by the sources. For a returning client,
   show what comes from the saved context and ask whether it still holds.
5. **Ask only what is missing**, at most 4 questions at a time, in this order:
   - the business: what it does and how it wants to be seen;
   - the job: what will be created and what problem it solves;
   - the audience and the goal;
   - the brand: logo, colours, fonts, tone of voice;
   - references and competitors, liked and disliked, and for each one the exact
     product, with a photo or link when there is one;
   - deadline, budget limits and restrictions;
   - the questions of each chosen type.

   Use open questions. Offer options only when the choice is closed.
6. **Mark what is unknown** as `PENDENTE`. Do not press for an answer the
   designer does not have, and do not fill it in.
7. **Write the document** from [template.md](template.md) and save it.
8. **Close** with the file path, the list of pending items, and `/start-debrief`
   as the next step (if that skill is not installed, say it is not available
   yet).

## Output

`projects/<client>/briefing.md`, under the current working directory.

## Guardrails

- Never invent or assume an answer. A suggestion of yours goes in the document
  only after the designer accepts it.
- Never propose or create artwork.
- Never overwrite an existing briefing without asking.
- Never state a legal or printing requirement as fact. Ask the designer for it.

## Checklist

- [ ] Every chosen design type has its section.
- [ ] Every field is answered or marked `PENDENTE`.
- [ ] Every answer comes from the designer, the notes or the saved context.
- [ ] The pending list matches the `PENDENTE` fields.
- [ ] No `{{placeholder}}` or template comment is left in the file.
