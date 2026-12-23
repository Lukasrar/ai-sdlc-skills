---
name: teach-me
description: Teaches one concept or technology as a short HTML lesson written as one connected explanation, with a real example, an everyday analogy told as a scene, and humor that comes from the situation. Use when the user asks to learn, study or be taught something, or says an explanation was too technical or hard to follow. Not for quick factual questions in the middle of other work.
argument-hint: "<topic or question> [link or file]"
---

# Teach me

## Goal

Make the reader understand one concept well enough to explain it to someone
else, in a text that reads like one continuous conversation: every paragraph
picks up the previous one and hands over to the next. A lesson full of correct
but disconnected sentences has failed, even if every section is present.

## Inputs

- **Topic or question**: `$ARGUMENTS`. If it is empty, ask what they want to
  learn and stop.
- **Link or file** (optional): read it first and build the lesson around it.
- **Depth**: short by default. Go deeper only when the user asks (see
  "Going deeper").

Read [style.md](style.md) before writing. It defines who the reader is, the
language and the voice. If style.md and this file ever conflict on flow,
this file wins: connected flow is not negotiable.

Default lesson language is natural Brazilian Portuguese, even if the question
came in English. Only write the lesson in English when the user asks for
English. Assume the reader is a working software engineer: do not re-explain
basics they use daily (HTTP, JSON, REST, APIs) unless the concept depends on
a detail of them. Connect the new concept to what they already know.

## Workflow

1. **Pick one concept.** If the request covers several ("teach me AWS"),
   offer a short ordered list, recommend where to start, and wait. A question
   like "what is X and why use it?" is one concept.

2. **Read before teaching.** Open 1 to 3 primary sources: official docs, the
   specification, the paper, or the creator's own writing. Do not teach from
   memory. If no primary source can be opened, tell the user and ask whether
   to go on without one.

3. **Find the example and the analogy.**
   - The **example** is one small, realistic case with names and values: a
     shop, an order, an amount. Use the same example from the first line to
     the last question. If it includes code that can run here, run it, and
     report the result inside the story in one clause. Never interrupt the
     story with meta-commentary about how the lesson was produced.
   - The **analogy** comes from everyday life: restaurant, delivery, moving
     house, construction, football, family party, traffic, queue. Avoid
     other technologies, war and illness. It must work as a scene a person
     can picture, not as a list of correspondences. If the analogy needs a
     table to be understood at all, choose another analogy.

4. **Write the lesson.** Copy [template.html](template.html) to
   `./lessons/<slug>.html` and fill it in. The shape below is a guide, not a
   set of mandatory boxes: merge or drop a part when the concept does not
   need it. What is mandatory is the movement from one part to the next.

   1. **The problem, happening.** Open inside the example: who wanted what,
      what they did, what went wrong, and the question that leaves behind.
      Let the opening breathe; do not compress it into a telegram. The
      technical name may appear here in passing — the title already says
      it, so there is no suspense to protect.
   2. **Why it went wrong.** Stay in the same example and show the cause
      with the real values, so the reader feels the missing piece before
      hearing its name. End by naming what was missing, in plain words.
   3. **The analogy, as a scene.** Tell the everyday version as a small
      story with people doing things. Then walk back to the real problem
      piece by piece, in prose, in the same order the scene presented
      them. A table may summarise this afterwards, never replace it.
      Finish by saying where the analogy stops being true, tied back to
      the example: what the cook would do that the program does not.
   4. **The name and how it solves the problem.** Now present the concept
      properly — what it is, in one plain sentence — and replay the opening
      example with it in place, so the reader sees the same scene ending
      differently. Show the smallest piece of real code or configuration
      that makes the difference, and say what each part of it does.
   5. **When to use it, and when not to.** Ground each case in a situation,
      not a feature list. Include the honest limits and the common trap,
      still connected to the example when possible.
   6. **Mini-dictionary.** Only terms that were actually new in this
      lesson, one plain line each. If a term needed the dictionary to be
      understood in the text, it was introduced too late: fix the text.
   7. **Your turn.** 3 questions that apply the idea to a new situation,
      with hidden answers. The questions should need the idea, not memory
      of the wording.
   8. **Sources.** What you read, with one marked as the next step.
   9. **In a few words** — always the final section of the document, after
      the sources, written in the lesson's language. Restate the original
      question as the heading, then answer it directly in 3 to 5 sentences
      of technical language, the way the reader would answer a colleague
      or an interviewer: what it is, why use it, and how it compares with
      the obvious alternative or what the main trade-off is. No analogy,
      no humor, no story here — by this point the terms have been
      explained, so use them precisely. It must stand on its own: someone
      who reads only this section gets a correct, complete short answer.
      Example shape:

      > **What is gRPC, why use it, and how does it compare with REST?**
      >
      > gRPC is an RPC framework where client and server share a contract
      > defined in a `.proto` file, from which the code for both sides is
      > generated. Messages travel as Protocol Buffers, a compact binary
      > format over HTTP/2, with support for streaming and deadlines. It
      > pays off between internal services, where a strong contract and
      > performance matter. REST with JSON is still better for public APIs
      > and browsers, for its readability and native support.

5. **Revision pass for flow.** Before checking anything else, read the
   lesson as if aloud and fix:
   - any paragraph that does not start by picking up the previous one
     (the problem, the example, a word just used);
   - any sentence whose connection to the sentence before it is not obvious
     — attach its reason with a connector in the lesson's language;
   - any pronoun without a clear owner, and any jump where the reader would
     ask "wait, why?";
   - any run of short, same-length sentences. Most sentences should carry a
     complete thought with its reason attached. Short sentences are for
     punch, once in a while, not the default rhythm;
   - any basic the reader already dominates being re-explained;
   - any joke that was inserted to fill a quota. Humor comes from the
     situation — the Friday deploy, the free coffee maker — and zero jokes
     in a section is fine. If removing the jokes breaks the explanation,
     the jokes were carrying weight they should not carry.

6. **Check** the lesson against the checklist below and fix what fails.

7. **Open the file** (`open` on macOS, `xdg-open` on Linux) or give its
   path. In the chat, give the "In a few words" answer exactly as it closes
   the document, and offer one specific thing to go deeper on. Do not paste
   the rest of the lesson.

### Going deeper

When the user asks for more, add one section to the same file, just before
the mini-dictionary, about the part they asked for. Reuse the example and
the analogy, keep the same connected flow, and read a source for the new
claims. Do not rewrite the rest. "In a few words" stays the final section.

## Output

`./lessons/<slug>.html`: one self-contained file that opens offline and
takes about five minutes to read. Around 700 to 1,000 words of explanation,
not counting the dictionary, the answers and "In a few words". Fewer, fuller
sections beat many thin ones.

## Guardrails

- Never use a technical term before explaining it in the same sentence, in
  plain words. If a plain word works, use the plain word.
- Never hide the technical name to create suspense, and never delay a
  definition to a later section.
- Never let a joke replace an explanation or bend a fact. Never joke about
  the reader not knowing something. If a joke needs explaining, cut it.
- Never call something simple, easy or obvious.
- Never hide the limits: say where the analogy fails and when the concept
  is the wrong choice.
- Never invent a source, number or quote. Show a measurement only if a
  source gives it or you ran it, and say which.
- Never add depth the user did not ask for.

## Checklist

- [ ] Read as if aloud, every paragraph starts by picking up the previous
      one and ends pulling the next.
- [ ] No sentence could change position without breaking the text.
- [ ] The same example, with the same names and values, runs from the
      opening to the final questions.
- [ ] The analogy is told as a scene and mapped back in prose; it is
      understandable without any table, and says where it fails.
- [ ] The technical name appears early and is defined where it first
      matters, not withheld for a later section.
- [ ] No basic the reader already dominates was re-explained.
- [ ] Humor comes from the situation; removing it leaves the explanation
      whole.
- [ ] Every claim comes from a source opened in this session or from code
      that was run.
- [ ] Every technical term used is defined where it appears; the
      mini-dictionary only repeats what was new.
- [ ] No `{{placeholder}}` or template comment is left in the file.
- [ ] The questions need the idea, not just memory of the text.
- [ ] The document ends with "In a few words", in the lesson's language:
      the original question restated and answered in 3 to 5 technical
      sentences — what it is, why use it, comparison or main trade-off —
      with no analogy or humor, and readable on its own.