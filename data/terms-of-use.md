# Terms of use

Each source is open to every member of the chair, and to Claude, unless its terms say otherwise.

## Where terms are written

- In the column `terms` of [the data map](data-map.md), for each raw source and each processed file.
- In a `README.md` in the source's folder, `raw/<source>/`. It gives the terms, even when they are `open`, or says that they are not yet stated.

`terms` reads `open`, `chair only`, or a restriction in the words that the provider used. Do not add to those words, because the entry binds everyone who reads it.

A processed file and a review sheet take their source's terms unless the build author says otherwise. Where a build reads several inputs whose terms differ, the finished file has the terms its build author chose (recorded in the build's `decisions.md` and in `datamap.csv`).

A replication package ships only what the authors allow.

## Sources that may not reach an outside service

Claude Code sends what Claude reads to Anthropic's servers. Some providers bar that.

Claude's instructions cover a source whose terms bar outside services, and a source whose terms say not to open its files. Both are restricted. In `data-processing`, the restriction applies as soon as the source's `README.md` or its row in the data map states it, and for [a new delivery](../curator/add-a-delivery.md) as soon as you state it. Claude then opens no file of the source. By any route, it shows no row or value of the source: only counts, and the names and types of variables. Claude never opens the log of a build that reads the source. Four fixed searches take only these from the log:

- the outcome
- the counts the steps print
- the command that stopped
- the build's own sentences

You read the rest of the log yourself. Two logs hold only names, types and counts, and Claude may read them whole: the log of an explore file that Claude wrote with `describe` and `count` alone, and `release.log`. For a new source, Claude asks for the terms before it opens a file. `chair only` does not bar anything. A raw source whose terms nobody has stated stays closed in the same way until the data curator states them.

In a project, a source is restricted if its terms bar outside services, or if its `README.md` says not to open the files or says that the terms are not yet stated. Before running an explore file on a source, or reading more of a log than its command, its outcome line and Stata's error, Claude reads the source's `README.md` and terms. On a restricted source, Claude shows only counts, the outcome line and Stata's error, and stops where a task (including [a diagnosis](../researcher/find-why-a-run-failed.md)) needs the records. An input read from a project's old folder has no `README.md` or terms in the data root, so Claude treats it as restricted until you state its terms.

**What can go wrong.** These are instructions, [not locks](../claude/working-with-claude.md#locks-and-instructions). Decide first whether the provider's terms let Claude work on the source.
