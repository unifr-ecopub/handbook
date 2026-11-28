# Follow the daily routine

Open [one session](../start/set-up-your-machine.md#open-your-first-session-and-answer-the-trust-question) on the project each working day. [Words](../reference/words.md) defines pull, step, full run, exhibit, commit and push. Claude commits and pushes when you ask, and never on its own; it asks before `release.do`. Scientific choices are yours, and Claude writes them into `decisions.md`.

```mermaid
flowchart LR
  A["Pull"] --> B["Work on one step"]
  B --> B
  B --> C["Run everything"]
  C --> D["Commit and push"]
  D --> A
```

| When | Ask Claude | Check |
|---|---|---|
| You start | "Pull." | One sentence on what came. |
| You want code | "Write a step that merges these two datasets." | The D-number of each choice that Claude asked you to make. |
| You want to see data | "How many rows have no value for 2019?" | The answer. No result changed. |
| You try a step | "Run only the step that makes the main table." | `Step complete: <step>` |
| Before you commit results | "Run everything." | `Run complete` |
| You stop | "Commit and push." | Claude lists the files, and says that it is pushed. |

If you do not know how a run ended, ask "Did my run finish?"

"Commit." alone commits and does not push; "Push." alone pushes your earlier commits. In both cases Claude pulls first. Before a commit, Claude lists the files and commits them without a second question.

After a change to `paper/draft/` or `paper/results/`, Claude updates `paper/draft/main.pdf` with `latexmk` and reports whether the PDF compiled or which missing exhibits stopped it. If `latexmk` is not installed, Claude says so.

On Windows, Claude cannot start a run that needs R or Python: [you start it yourself](work-with-r-steps.md#run-the-project-on-windows).

**Untested on Windows.** Until Claude's git works there, use [GitHub Desktop's buttons](fix-a-rejected-push-or-a-conflict.md#if-claude-cannot-use-git-on-your-machine) instead.

## When Claude proposes a full run first

Claude proposes a full run, and you decide, in three cases:

- Before one step, if an earlier step or [a pin](../data/versions-and-pins.md#a-pin) changed since your last full run, or no full run finished on this machine.
- After "Pull." alone, if the pull brought code, pins or results.
- Before a commit, if results changed and no full run made them.

One case needs no question: you asked for a commit or a push, and the pull that Claude makes first brings code, pins or results. Claude then runs everything, names each file the run rewrote and why it changed, and commits those files too, before any push.

## What a single step does not tell you

A single step runs on the working files as they were: the files in `temp/` that earlier steps saved. So it cannot show whether other results changed, and it marks the data flow page, `code/README.md`, not current. If a Stata step draws random numbers after an earlier step has drawn some, it gives other numbers when run alone than in the full run. The full run's numbers are the ones that count. Report a number only after a full run. See also [What never to do](../reference/never-do.md).
