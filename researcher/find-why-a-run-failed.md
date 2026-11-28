# Find out why a run failed or a number looks wrong

When a run ends `Failed:`, or an exhibit is not what you expect, Claude finds the cause before it changes any code.

## Ask Claude for the cause

**Ask Claude.** In the project:

```prompt
The run failed: why?
```

Or, for an exhibit that looks wrong:

```prompt
This number looks wrong.
```

Claude reads the run's log and makes the fault appear again through `master.do`. It then looks at the data with [explore files](../reference/words.md), and starts with counts. Before its first explore file, Claude checks the `README.md` and the terms of each source that the step uses. It also checks them before it reads more of a log than the command, the outcome line and Stata's error. Claude then reports the cause: the file, the line, and what happens there. On Windows, [you start each run that needs R or Python yourself](work-with-r-steps.md#run-the-project-on-windows).

**Claude will ask you.** The value you expected, if neither the log nor git shows it.

**What can go wrong.** An explore file can print rows of the data into the session. Claude's instructions restrict what it may show, and these are instructions, [not a lock](../claude/working-with-claude.md#locks-and-instructions):

- A source is restricted if its terms bar outside services, or if its `README.md` says not to open its files or that its terms are not yet stated ("chair only" alone does not restrict it). An input read from [an old folder](../reference/words.md) through an `old_` pin has neither terms nor a README, so it is restricted until you state its terms.
- For [a restricted source](../data/terms-of-use.md#sources-that-may-not-reach-an-outside-service), Claude's instructions let it show only counts and, from a log, only the outcome line, Stata's error and counts.
- If the cause cannot be found without the records, Claude says so and stops.

## Decide what Claude proposes

Claude proposes the smallest change at the cause, and waits for your answer:

- **A fault in the code.** Say yes, and Claude changes it.
- **A scientific choice,** such as which rows to keep. Claude lists the options and adds an Open question to [`decisions.md`](record-a-scientific-choice.md).
- **A fault in [a raw delivery](../reference/words.md).** A cleaning step corrects it, under a D-number.
- **A fault in [a version](../data/versions-and-pins.md).** Only the data curator can correct it, in a new version.
- **A command that Stata does not know** (`command <name> is unrecognized`). The project lacks a package: see [Add a Stata package to a project](add-a-stata-package.md).
- **A fault of the machine.** The run stops before any step, for example at the data root, R, Python or the old folder. Claude checks the machine as in [Set up your machine](../start/set-up-your-machine.md#let-claude-check-the-machine-and-run-everything).

## Check the fix

A full run that fails during a step has cleared `temp/` and `paper/results/`, and marks the data flow page, `code/README.md`, not current. Do not commit that state: the next full run makes the exhibits and the page again.

A run clears nothing in `temp/` or `paper/results/` when it stops on a check before the steps:

- Stata's version
- [the guard](../reference/words.md)
- `ado/`
- the data root
- `pins.do`, and the deliveries and versions it names
- old-folder checks
- the steps' file names
- software checks: R and Python, where the run needs them
- the step or explore name

Every check in this list but the last stops before `master.do` opens a dated log in `logs/`. Claude then reads the `Failed:` line in the log that Stata writes in `code/` (`master.log`, or the step's `.log`), or asks what Stata displayed in its window.

**Check.** The step ends `Step complete`. A full run then ends `Run complete`, and Claude names each exhibit that changed.

The sentence after `Failed:` often says what to do: see [Messages of a project run](../reference/messages-project-run.md). Never type a command that [Stata's own message](../reference/messages-project-run.md#during-the-steps) proposes.
