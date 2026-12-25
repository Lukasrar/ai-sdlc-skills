# Label

## File

- Size in millimetres, with the viewBox in the same units:
  `<svg width="66mm" height="126mm" viewBox="0 0 66 126">` for a 60 × 120 mm
  label with 3 mm of bleed.
- Backgrounds reach the edge of the bleed. Text and logo stay inside the safe
  margin.
- Group and name the layers: `background`, `art`, `text`, `placeholders`,
  `guides`. Guides show the cut and safe lines and can be hidden.
- Keep text as text, so it can be edited. Note in `notes.md` that it must be
  converted to outlines before printing.

## Working defaults

These are starting values, not print rules. Use the print shop's requirements
when known, and otherwise list these in `notes.md` to be confirmed.

- Bleed: 3 mm. Safe margin: 3 mm.
- Smallest text: 6 pt (about 2.1 mm in the viewBox).
- Colours in RGB; the print shop or the designer converts them.

## Composition

- Front, in reading order: brand, product, fragrance, then quantity.
- Back: mandatory texts in one block, with space kept for the barcode.
- On a round bottle only the middle of the label faces the viewer. Keep what
  matters most centred.
