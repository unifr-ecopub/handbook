# Read the data flow page

The data flow page is `code/README.md` in your project. `master.do` writes it at the end of every full run: what the run read, saved, merged and appended, with [keys](../reference/words.md) and counts. Nobody edits it. It names files and gives counts, and never shows records. It carries no dates, so a run that changes nothing leaves it as it was.

The page records what your steps read with `chair_use`, and what they save, merge and append with `chair_save`, `chair_merge` and `chair_append`. Every step must save, merge and append with these programs, and read a version of a dataset with `chair_use`. In a step's code, the page finds the raw deliveries, inputs of [the old folder](../reference/words.md) and tables made by hand that the step reads. How to write a step is in [the daily routine](daily-routine.md) and the guides for [R steps](work-with-r-steps.md) and [Python steps](work-with-python-steps.md). In the tables of working files, merges and appends, a file is named only where its name is written in full in a step's code. Files whose names are built during the run, in a loop for example, share one row per step, such as "3 files, names built at run time".

## What each part shows

The page opens with its title, **Data flow**, and the line "Written by `code/master.do` on every full run. Not edited by hand."

**The diagram.** A box for each source, dataset and working file that the run used, and one for the exhibits. The line below the diagram says what the shapes mean, for example "Pills: raw sources. Dashed: hand-made tables. Rectangles: datasets, working files and exhibits." A solid arrow goes to each saved file from the files that its data came from. "Dotted arrows: read by the step, not traced." A run with too many arrows shows `Too large to draw (<n> arrows).` instead.

**Sources.** The columns are Source, Kind, Version and Step. Each line of `code/pins.do` has a row: a dataset (`processed`, at its version), a raw delivery (`raw*`, at its date) or an input of the old folder (`old folder*`, at its path there). Each table made by hand that a step names has a row too (`hand-made*`). The column Step names the steps that read the source, or shows `–` for none. The star means "named in the code, not recorded by the run".

**Working files.** The columns are File, Saved by, Key and Rows: each working file once, with the step that saved it last, the key that `chair_save` checked, and its rows.

**Merges.** The columns are Merge, Matched, Master only and Using only. Each row gives the step, the type and key (such as `1:1 on <key>`), the master and using files, and the counts. "×N loop, counts summed" marks several similar merges in one step; "° through a temporary file" marks a side that went through a temporary file. The rows that did not match are in `logs/qa/<step>_merge<n>.csv`.

**Appends.** Only where the run made any. The columns are Append, Master rows and Using rows.

The last line says "Records `chair_save`, `chair_merge` and `chair_append` only." A plain merge or append leaves no row at all: [a code review](review-code-and-paper.md) finds it.

## A working file marked not recorded

```text
| <file> | – | not recorded | – |
| <n> files, names built at run time | – | not recorded | – |
```

The file is in `temp/`, but no `chair_save` of this run wrote it as it now is. So its key was not checked, and its rows are not known. This happens when:

- a step wrote it without `chair_save`, with a plain save in Stata, R or Python;
- a step saved it with `chair_save`, and then it was written again another way, in the same step or a later one (the page misses [one such case in R and Python](update-from-the-template.md#check-the-result));
- it lies in a folder inside `temp/`, and this run did not save it. A full run empties `temp/` itself, not the folders inside it, so a file that an earlier run left there is listed too.

**Ask Claude.** In the project:

```prompt
Review my code.
```

Claude quotes the row. It also quotes each line of a step that saves without `chair_save`, with the file that the line is in. Once the step saves the working file with `chair_save`, ask "Run everything."

## A Not current line

Under the line "Written by …", the page may carry one or more of these:

```text
**Not current:** `<step>` ran alone since.
**Not current:** full run stopped at `<step>`.
**Not current:** a step of the last full run deleted `temp/chair_flow.txt`.
```

The rest of the page still shows the last full run that wrote it, but your working files or results may now differ from the page.

- **Ran alone since:** you ran [one step](daily-routine.md#what-a-single-step-does-not-tell-you). An explore file adds no such line.
- **Full run stopped at:** the last full run failed at that step, or at `paper/results/README.md` when the results page could not be written. [Find out why it failed](find-why-a-run-failed.md) first.
- **Deleted `temp/chair_flow.txt`:** a step erased the file where the run keeps its records. This line can remain after a run that ended `Run complete`. It disappears only when no step erases that file any more. Ask Claude which step does it.

**Ask Claude.** In the project:

```prompt
Run everything.
```

**Check.** The run ends `Run complete`, and the page is written again, with no Not current line. Before submission, the page has no working file marked not recorded and no Not current line: `checklist.md` asks for both.

**What can go wrong.** If your project had its own text in `code/README.md`, the run leaves it as it is and writes no page. The log then says:

```text
Data flow page not written: code/README.md is hand-written.
```

Ask Claude to move your text to `docs/`, so that the run can write the page. [An update from the template](update-from-the-template.md) proposes the same move.
