# Record a scientific choice

A scientific choice is yours: which sample, which threshold, how to cluster. Claude writes each one into `decisions.md`, the project's record.

```mermaid
stateDiagram-v2
  [*] --> Open: Claude asks
  Open --> Decided: you answer
  Open --> Provisional: you say "You decide."
  Provisional --> Decided: you confirm, or choose otherwise
  Decided --> Decided: you change your mind
```

## Answer in plain words

Claude asks for each choice that a task needs, and proposes options. Answer in the conversation. Claude writes a row under **Decided** with your words quoted, your name and the date, and tells you its number, such as `D3`.

If you state a choice without being asked, Claude records it in the same way. A guess, a default, silence or "whatever is usual" is not a choice: Claude asks again.

**Claude will ask you.** Your name, once. It never takes a name from the machine or from git.

Your colleagues see the row once `decisions.md` is committed and pushed.

**Check.** `decisions.md` holds the row, and the header of each step that applies the choice names the D-number on its `DECISIONS APPLIED` line.

## Leave a choice open, or hand it to Claude

Without your answer there is no decision. The question stays under **Open**, and the code that needs it waits.

Claude decides only if you hand the question over explicitly, as in "You decide." It writes the row under **Provisional** with its reason and the other options, and the code goes on. When you [move an old project in](move-an-existing-project-in.md), the choices that you do not answer also go under **Provisional**, "kept from the old project", so that its code runs.

Before submission, [the checklist](review-code-and-paper.md) asks you to confirm or overturn each provisional choice, in your project and in the [builds](../reference/words.md) of the datasets it reads. Confirm one in plain words: Claude adds a row under **Decided** with the same D-number.

## Change your mind

Say so. Claude adds a dated row under **Decided** with the same D-number, and the old row stays as it was recorded.

## Record a licence yourself

**Only you do.** An author records any licence, or any other choice that grants rights to others or binds the authors, in `decisions.md` themselves. Claude leaves such a choice under **Open**.
