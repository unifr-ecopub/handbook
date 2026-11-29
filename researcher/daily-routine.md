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
| You want code | "Write a step that merges these two datasets." | The D-number of each choice Claude asked you. |
| You want to see data | "How many rows have no value for 2019?" | The answer. No result changed. |
| You try a step | "Run only the step that makes the main table." | `Step complete: <step>` |
| Before you commit results | "Run everything." | `Run complete` |
| You stop | "Commit and push." | Claude lists the files, and says that it is pushed. |

If you do not know how a run ended, ask "Did my run finish?"

"Commit." alone commits and does not push; "Push." alone pushes your local commits. Either way Claude pulls first, and before a commit it lists the files and commits them at once.

After a change to `paper/draft/` or `paper/results/`, Claude updates `paper/draft/main.pdf` in place with `latexmk` and reports whether it compiled or which missing exhibits stopped it. If `latexmk` is absent, Claude says so.

On Windows, Claude cannot start a run that needs R or Python: [you start it yourself](work-with-r-steps.md#run-the-project-on-windows).

**Untested on Windows.** Until Claude's git works there, [GitHub Desktop's buttons](fix-a-rejected-push-or-a-conflict.md#if-claude-cannot-use-git-on-your-machine) stand in.

## When Claude proposes a full run first

Claude proposes a full run, and you decide, in three cases:

- Before one step, if an earlier step or [a version](../data/versions-and-pins.md) changed since your last full run, or no full run finished on this machine.
- After "Pull." alone, if it brought code, versions or results.
- Before a commit, if results changed and no full run made them.

One case needs no question: when the pull before a commit or push you asked for brings code, versions or results, Claude runs everything first. It names each file the run rewrote and why it changed, and commits those files in the same commit.

## What a single step does not tell you

A single step runs on the working files as they were: the files in `temp/` that earlier steps saved. So it cannot show whether other results changed, and it marks the data flow page, `code/README.md`, not current. A Stata step that draws random numbers after another step that drew gives other numbers run alone than in the full run, and the full run's numbers are the ones that count. Report a number only after a full run. See also [What never to do](../reference/never-do.md).
