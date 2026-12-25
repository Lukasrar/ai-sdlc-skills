---
name: start-design
description: Creates the artwork for an approved design debrief, proposing visual directions and then drawing the chosen one as editable SVG at real size, checked against the acceptance criteria. Covers labels. Third step of the design flow. Use when the user wants to design, draw or create the artwork of a job that already has a debrief. Not for writing or refining a briefing or debrief.
argument-hint: "[client]"
---

# Start design

## Goal

Draw the artwork that the approved debrief describes, and nothing else.

## Inputs

- **Debrief**: `projects/<client>/debrief.md`. If the client is not given, list
  the folders in `projects/` and ask. If there is no debrief, or its status is
  not `Aprovado`, say so, point to `/start-debrief` and stop.
- **Client files** (optional): logo, photos, texts, print shop requirements.
- **Reference products** (optional): the brands, products or images named in the
  debrief or by the designer.
- **Existing design** (optional): `projects/<client>/design/`.

The person answering is the designer. Talk and write in their language.

## Workflow

1. **Read** the debrief and the client files. If a design exists, ask whether to
   change it or start a new version. Never overwrite a version.
2. **Open the reference** for the design type:
   - label: [references/rotulo.md](references/rotulo.md)

   For any other type, say this skill does not cover it yet and stop.
3. **Study the reference products**, when a reference is named. A reference means
   its real products, not the mood of the brand.
   - Look at photos of the packaging, from the designer or found online. Start
     with the product closest to this job, and check for old and current lines.
   - For each product looked at, write down the name, where the image came from,
     and the label's shape, layout, type, colours, ornament and finish.
   - If no photo can be seen, say so and ask for one. Never work from memory.
4. **Report what is missing.** A blocking item still open, or a mandatory text
   or logo not supplied, makes the work a **draft**. Say so before drawing.
5. **Propose 2 or 3 directions.** For each: name, idea, colours with hex codes,
   fonts with their licence, and composition. With a reference, say which
   product each direction starts from and what it takes from it. They must
   differ in more than colour. Ask the designer to choose one. Do not draw
   before the choice, unless they asked for several examples: then draw them, each as a version.
6. **Draw** the chosen direction, one SVG per deliverable.
7. **Look at the result.** Render it with a tool already on the machine and check
   for overlap, cut text and low contrast. Fix and render again. If nothing can
   render it, say it was not checked visually.
8. **Check every acceptance criterion** of the debrief: passed, failed or cannot
   be checked, with the reason.
9. **Write** `notes.md`: chosen direction, colours, fonts, placeholders, the
   criteria results, the reference products looked at and what is left before
   printing.
10. **Show** the files, ask for changes, and repeat from step 6 as a new version.

## Output

In `projects/<client>/design/v<n>/`:

- one SVG per deliverable, such as `frontal.svg` and `contrarrotulo.svg`;
- `preview.html`, showing the pieces side by side;
- `notes.md`.

## Guardrails

- Never draw without an approved debrief.
- Never make up a logo, mandatory text, legal statement, barcode, QR code or
  registration number. Reserve the space with a visibly marked placeholder.
- Never replace the reference products with a general idea of the brand.
- Follow the label design of the reference products, but never copy a logo,
  name, icon, illustration or claim, and never make a lookalike that could be
  mistaken for the original.
- Never add text or claims that the debrief does not list.
- Never call a draft ready to print.
- Never change the debrief. If it is wrong, point to `/start-debrief`.

## Checklist

- [ ] The designer chose the direction, or asked for several examples.
- [ ] Every named reference was looked at as product photos, or the designer was
      told it was not.
- [ ] Every deliverable has its SVG at the size in the debrief.
- [ ] Every text is spelled as in the debrief.
- [ ] Every placeholder is visible in the art and listed in `notes.md`.
- [ ] Every acceptance criterion has a result.
- [ ] The result was rendered and looked at, or that is stated as not done.
