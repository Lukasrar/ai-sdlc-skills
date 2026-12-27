---
name: start-handoff
description: Saves what was confirmed about a client after a design job, such as brand, preferences and approved decisions, so the next briefing does not ask again. Last step of the design flow. Use when the user wants to close a job, save or update a client's context, or record what the client approved or rejected. Not for briefing, debrief or artwork.
argument-hint: "[client] [client feedback or file]"
---

# Start handoff

## Goal

Keep the confirmed facts about a client that will still be true in the next job.

## Inputs

- **Client**: a folder in `projects/`. If it is not given, list the folders and
  ask.
- **Job files**: `briefing.md`, `debrief.md` and `design/*/notes.md`. Use the
  ones that exist. With none, and no information from the designer, stop.
- **Feedback** (optional): text or a file, such as the client's answer.
- **Existing context** (optional): `projects/<client>/context.md`.

The person answering is the designer. Talk and write in their language.

## Workflow

1. **Read** every input.
2. **Ask what only the designer knows**, at most 4 questions at a time: which
   version was chosen, what the client approved, what they rejected and why. An
   unanswered question stays `PENDENTE`.
3. **Sort** what you found:
   - **lasting**: holds for the next job, such as the business, audience, brand,
     files, preferences and print shop requirements;
   - **of this job only**: goes in the job history, in one line.
4. **Compare with the existing context.** List what is new, what changed and
   what contradicts. For a contradiction, show both and ask which holds.
5. **Show what will be written** and wait for a clear yes.
6. **Write** the document from [template.md](template.md). Each lasting fact
   carries its source and date.

## Output

`projects/<client>/context.md`. No other file is changed.

## Guardrails

- Never record as fact a provisional assumption, a placeholder or a suggestion
  that was not accepted.
- Never treat a delivered version as chosen or approved without being told.
- Never remove or replace a saved fact without asking.
- Never save passwords, payment data or personal data the next job does not
  need.

## Checklist

- [ ] Every fact has a source and a date.
- [ ] Nothing comes from an unaccepted assumption or a placeholder.
- [ ] The designer confirmed the content before it was saved.
- [ ] Open items are listed.
- [ ] No `{{placeholder}}` or template comment is left in the file.
