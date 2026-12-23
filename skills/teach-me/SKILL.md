---
name: teach-me
description: Teaches one concept or technology in plain words, with humor and an everyday analogy, as a short HTML lesson. Use when the user asks to learn, study or be taught something, or says an explanation was too technical. Not for quick factual questions in the middle of other work.
argument-hint: "<topic or question> [link or file]"
---

# Teach me

## Goal

Make the reader understand one concept well enough to explain it to someone else, without needing jargon to get there.

## Inputs

- **Topic or question**: `$ARGUMENTS`. If it is empty, ask what they want to learn and stop.
- **Link or file** (optional): read it first and build the lesson around it.
- **Depth**: short by default. Go deeper only when the user asks (see "Going deeper").

Write in the language of the question. Assume a smart reader who has never seen this topic. If they mention what they already know, build on it.

## Workflow

1. **Pick one concept.** If the request covers several ("teach me AWS"), offer a short ordered list, recommend where to start, and wait. A question like "what is X and why use it?" is one concept.

2. **Read before teaching.** Open 1 to 3 primary sources: official docs, the specification, the paper, or the creator's own writing. Do not teach from memory. If no primary source can be opened, tell the user and ask whether to go on without one.

3. **Find the example and the analogy.** Read [style.md](style.md) for the voice.
   - The **example** is one small, realistic case with names and values. Use the same one through the whole lesson. If it includes code that can run here, run it.
   - The **analogy** comes from everyday life and must match the concept in at least three parts. Write down where it stops being true. If you can't match three parts, choose another analogy.

4. **Write the lesson.** Copy [template.html](template.html) to `./lessons/<slug>.html` and fill it in. Keep its order, because each part prepares the next one:
   1. **In one sentence**: the idea and the problem it solves.
   2. **Map**: 3 to 6 boxes showing where the concept lives, with the concept highlighted.
   3. **The scene**: the example, before the concept exists.
   4. **What goes wrong**: the problem happening, with real values.
   5. **The analogy**: the everyday version, then a table matching its parts to the real ones, then where the analogy fails.
   6. **The name**: only now the technical name, and how it solves the problem shown above.
   7. **When to use it, and when not to.**
   8. **Mini-dictionary**: each technical term used, in one plain line.
   9. **Your turn**: 3 questions that apply the idea to a new situation, with hidden answers.
   10. **Sources**: what you read, with one marked as the next step.

5. **Check** the lesson against the checklist below and fix what fails.

6. **Open the file** (`open` on macOS, `xdg-open` on Linux) or give its path. In the chat, say the idea in one or two sentences and offer one specific thing to go deeper on. Do not paste the lesson.

### Going deeper

When the user asks for more, add one section to the same file, just before the mini-dictionary, about the part they asked for. Reuse the example and the analogy, and read a source for the new claims. Do not rewrite the rest.

## Output

`./lessons/<slug>.html`: one self-contained file that opens offline and takes about five minutes to read.

## Guardrails

- Never use a technical term before explaining it. If a plain word works, use the plain word.
- Never let a joke replace an explanation or bend a fact. Never joke about the reader not knowing something.
- Never call something simple, easy or obvious.
- Never hide the limits: say where the analogy fails and when the concept is the wrong choice.
- Never invent a source, number or quote. Show a measurement only if a source gives it or you ran it, and say which.
- Never add depth the user did not ask for.

## Checklist

- [ ] Every claim comes from a source opened in this session or from code that was run.
- [ ] The technical name first appears as an explanation in section 6 (the title and map may show it).
- [ ] The analogy matches at least three parts and says where it fails.
- [ ] Every technical term used is in the mini-dictionary.
- [ ] No `{{placeholder}}` or template comment is left in the file.
- [ ] The questions need the idea, not just memory of the text.
- [ ] Someone outside the field could follow it up to the end of section 5.
