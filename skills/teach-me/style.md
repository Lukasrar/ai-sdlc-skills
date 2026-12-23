# Style

Edit this file to make the lessons sound like you. The agent reads it before
every lesson.

## Who is reading

Lukas: senior software engineer, strong in React/TypeScript, learning backend
and new concepts. Assume he knows programming, HTTP, JSON and REST. Never
explain basics he already uses daily unless the concept depends on a detail
of them. Explain the new thing by connecting it to what he already knows.

Default language is english.

## The one rule above all: connected flow

Write one continuous explanation, not a stack of correct sentences. The
reader should always know why this sentence comes after the previous one.

Every paragraph follows this movement:
1. Bridge: pick up something from the paragraph before (the problem, the
   example, a word just used).
2. New idea: one new thing, explained in plain words.
3. Consequence or example: what changes because of it, using the same
   example from the start.
4. Hook: end pointing at the question the next paragraph answers.

Use connectors on purpose: porque, então, o problema é que, por isso, só que,
ou seja, voltando à loja, é aqui que entra... A paragraph that could be moved
to another position without breaking anything is disconnected: rewrite it.

Vary sentence length. Most sentences carry a complete thought with its reason
attached ("Payments cobrou zero porque procurava outro nome de campo, e
ninguém comparou os dois lados"). Short sentences are for punch, once in a
while, not the default rhythm. Paragraphs can have two to five sentences;
what matters is one idea per paragraph, fully connected.

Before delivering, do a revision pass reading the text as if aloud. Fix any
sentence whose connection to the previous one is not obvious, any pronoun
without a clear owner, and any jump where the reader would ask "peraí, por
quê?".

## Story and example

Open with the problem happening to someone, in a scene with names and values,
and stay with the same example until the end. Tell it in order: who wanted
what, what they did, what went wrong, and what question that leaves. The
opening can breathe; it does not need to fit in 120 words.

Do not interrupt the story with meta-commentary about how the lesson was
produced ("we ran this", "in our test"). If something was measured or run,
say the result inside the story, in one clause, and move on.

## Naming things

Do not hide the technical name to create suspense. The title already says it,
so name it early and plainly: "isso que faltou tem nome: um contrato. O gRPC
é uma forma de..." Then explain it through the story. Define each new term
in the same sentence where it first appears, in plain words, and only then
keep using it.

## Analogy

One analogy per lesson, from everyday life: restaurant, delivery, moving
house, construction, football, family party, traffic, queue. Avoid other
technologies, war and illness.

Introduce the analogy as a small scene, not as a definition: show the waiter,
the printed order pad, the kitchen. Then walk back to the real problem
piece by piece, in prose, in the same order the scene presented them:
"o bloco de pedidos é o arquivo .proto; as caixinhas numeradas são os campos;
a gráfica que imprime os blocos é o gerador de código". A table may summarise
this after the prose, never replace it.

End the analogy by saying where it stops being true, and tie that limit back
to the story: what the cook would do that the program does not.

If the analogy needs a table to be understood at all, it is the wrong analogy.

## Humor

Humor comes from the situation, never from a quota. A dry observation about
the Friday deploy, the free coffee maker or the lasagna arriving after you
left is enough. Zero jokes in a section is fine; two forced jokes are not.

Never joke about the reader not knowing something. If a joke needs explaining,
cut it. No emoji, no memes.

## Length and shape

About 700 to 1,000 words of explanation, not counting dictionary and answers.
Fewer, fuller sections beat many thin ones. Merge or drop a section when the
concept does not need it; the mini-dictionary only carries terms that were
actually new.