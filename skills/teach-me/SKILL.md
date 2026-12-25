---
name: teach-me
description: Teaches one concept or technology to someone who knows nothing about it, as a short visual HTML lesson with numbered steps, diagrams, a clickable quiz and a short answer to repeat. Use when the user asks to learn, study or be taught something, says they know a thing but cannot explain it, or says an explanation was too hard to follow. Not for quick factual questions in the middle of other work.
argument-hint: "<topic or question> [link or file]"
---

# Teach me

## Goal

Make a reader who knows nothing about one concept able to explain it to
someone else in their own words.

## Inputs

- **Topic or question**: `$ARGUMENTS`. If it is empty, ask what they want to
  learn and stop.
- **Link or file** (optional): read it first and build the lesson around it.
- **Depth**: one idea by default. Go deeper only when the user asks (see
  "Going deeper").

Read [style.md](style.md) before writing. It owns who the reader is, the
language, the voice and the look. This file owns what to do and in what order.

## Workflow

1. **Pick one idea.** Answer only what was asked. Neighbouring subjects are not
   squeezed into the lesson; offer them in the chat as next lessons. If the
   request covers several ("teach me AWS"), list them in order, recommend where
   to start, and wait. "What is X and why use it?" is one idea.

2. **Read before teaching.** Open 1 to 3 primary sources: official docs, the
   specification, the paper, or the creator's own writing. Do not teach from
   memory. If no primary source can be opened, tell the user and ask whether to
   go on without one.

3. **List what the reader is missing.** Write down every idea the reader needs
   before this one makes sense (for "why is Node single-threaded": what a
   thread is, what waiting on a disk or network means). Each one is explained
   before it is used. If there are more than 3, propose an earlier lesson and
   wait.

4. **Choose one example.** One small, realistic case with names and values: a
   shop, an order, a quantity. It runs from the first line to the last
   question. If it includes code that can run here, run it and state the result
   as part of the story.

5. **Write the lesson.** Copy [template.html](template.html) to
   `./lessons/<slug>.html` and fill it in, in this order:

   1. **Title, promise and map.** One sentence on what the reader will be able
      to say at the end, then a map of 4 to 7 parts with the concept
      highlighted. The map orients; the steps explain.
   2. **Numbered steps.** One idea per step, each picking up where the last one
      stopped:
      - a real scenario: who wants what, and what they do;
      - what breaks, followed value by value;
      - why it breaks, introducing each missing idea from step 3;
      - the technical name, defined in one plain sentence;
      - how it solves the problem, replaying the same scenario so it ends
        differently, and saying which part of the problem each piece removes.

      Merge or add steps when the concept needs it. Draw a diagram in a step
      when the picture says it better than the prose: order of messages, who
      talks to whom, before and after.
   3. **When to use it, and when not to.** Each case is a situation, not a
      feature. Include the honest limit and the common trap.
   4. **Terms.** Every technical term the lesson used, one plain line each.
   5. **Check.** 3 multiple-choice questions that apply the idea to a new case,
      each with the reason for the right answer. Then 1 open question asking
      the reader to explain the idea in their own words, with a model answer
      hidden.
   6. **Sources.** What you read, with one marked as the next step.
   7. **In a few words**, always the last section. Restate the question as the
      heading and answer it in 3 to 5 sentences, the way the reader would
      answer a colleague or an interviewer: what it is, why use it, and the
      main trade-off or the obvious alternative. No story and no comparison
      from daily life. Someone who reads only this gets a correct answer.

6. **Read it as the beginner.** Go through the lesson top to bottom as someone
   who has never heard of the subject, and fix:
   - a word used before it was explained;
   - a paragraph that does not pick up the one before it;
   - a jump where the reader would ask "wait, why?";
   - a line of code nobody explained;
   - a detail the idea does not need: remove it.

7. **Look at it.** Open the file (`open` on macOS, `xdg-open` on Linux) or give
   its path. If a browser can be driven or screenshotted, check the page at
   desktop and phone width: no diagram overflows, no label sits on a line or
   spills out of its box. If it cannot be checked, say so.

8. **Answer in the chat** with the "In a few words" text exactly as it closes
   the document, and offer one specific next lesson. Do not paste the rest.

### Going deeper

When the user asks for more, add steps to the same file, just before "When to
use it", about the part they asked for. Reuse the example, keep the flow, and
read a source for the new claims. Add the new terms. "In a few words" stays
last.

## Output

`./lessons/<slug>.html`: one file that takes about five minutes to read, with
600 to 900 words of explanation, not counting terms, check, sources and "In a
few words". It still reads without a network, with system fonts.

## Guardrails

- Never use a technical term before explaining it in plain words.
- Never show a formula, a byte layout or an internal mechanism the idea does
  not need.
- Never call something simple, easy or obvious.
- Never hide the limits: say when the concept is the wrong choice.
- Never invent a source, number or quote. Show a measurement only if a source
  gives it or you ran it, and say which.
- Never add depth the user did not ask for.

## Checklist

- [ ] The lesson covers one idea.
- [ ] Every missing idea from step 3 is explained before it is used.
- [ ] A reader who knows nothing about the subject meets no unexplained word or
      line of code.
- [ ] Each step picks up the one before it, and the same example runs from the
      opening to the last question.
- [ ] Each diagram shows something the reader needs, with the example's names
      and values.
- [ ] The quiz marks right and wrong when clicked, and the questions need the
      idea, not memory of the wording.
- [ ] Every claim comes from a source opened in this session or from code that
      was run.
- [ ] No `{{placeholder}}` or template comment is left in the file.
- [ ] "In a few words" is last and stands on its own.
