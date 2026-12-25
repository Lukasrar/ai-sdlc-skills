---
name: start-debrief
description: Refines a design briefing into a debrief that says exactly what will be made, with scope, acceptance criteria, provisional assumptions and the designer's approval. Second step of the design flow. Use when the user wants to refine or review a briefing, has new answers from the client, or asks for a debrief. Not for starting a briefing or for creating artwork.
argument-hint: "[client] [new information or file]"
---

# Start debrief

## Goal

Turn a briefing into an approved document that says exactly what will be made.

## Inputs

- **Briefing**: `projects/<client>/briefing.md`. If the client is not given,
  list the folders in `projects/` and ask. If there is no briefing, say so,
  point to `/start-briefing` and stop.
- **New information** (optional): text or a file, such as the client's answers.
- **Saved context** (optional): `projects/<client>/context.md`.
- **Existing debrief** (optional): `projects/<client>/debrief.md`.

The person answering is the designer. Talk and write in their language.

## Workflow

1. **Read** every input. If a debrief exists, ask whether to update it.
2. **Review the briefing** and list:
   - contradictions between answers, or with the new information;
   - vague answers that two designers would read differently;
   - pending items.
3. **Sort each item** using [blockers.md](blockers.md):
   - **blocking**: the design cannot start without an answer or an assumption;
   - **not blocking**: it stays pending.
4. **Ask the designer**, at most 4 questions at a time, blocking items first.
5. **Offer a provisional assumption** for each blocking item still without an
   answer: a concrete value, why it is reasonable, and what has to be redone if
   it turns out wrong. Record it only if the designer accepts it. If they
   refuse, the item stays open and the debrief cannot be approved.
6. **Write the acceptance criteria**: statements that can be checked with yes or
   no on the finished artwork.
7. **Write the document** from [template.md](template.md), with status
   `Aguardando aprovação`, and save it.
8. **Ask for approval**, showing the deliverables and the assumptions. If they
   ask for changes, edit and ask again. Set the status to `Aprovado` and the
   date only after a clear yes, and never while a blocking item is open.
9. **Close** with the file path, what is still pending with the client, and
   `/start-design` as the next step (if that skill is not installed, say it is
   not available yet).

## Output

`projects/<client>/debrief.md`. The briefing is not changed.

## Guardrails

- Never create or describe artwork: no layout, colour or font choices.
- Never record an answer or assumption the designer did not give or accept.
- Never present an assumption as a fact. Keep it marked as provisional.
- Never make up mandatory texts, legal statements, barcodes or registration
  numbers, even as an assumption. Use a clearly marked placeholder.
- Never approve on the designer's behalf.

## Checklist

- [ ] Every pending item of the briefing is answered, assumed or still pending.
- [ ] Every assumption was accepted and says what it affects.
- [ ] Every deliverable has at least one acceptance criterion.
- [ ] Out of scope is filled in.
- [ ] The status matches what the designer said.
- [ ] No `{{placeholder}}` or template comment is left in the file.
