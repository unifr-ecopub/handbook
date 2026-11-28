# Deliver the inputs a project still reads from its old folder

A project [moved in from its old folder](../researcher/move-an-existing-project-in.md#inputs-still-read-from-the-old-folder) may still read some inputs from there. Its results stay provisional until you deliver each one to the data root. The researcher's move-in report lists them for you.

**Only you do.** Get that list from the researcher, as it stands. For each input it gives the path inside the old folder, the size, the source as the researcher calls it, how it came, its terms in the researcher's words, and the date it was received where known.

## Ask Claude to deliver them

**Ask Claude.** In `data-processing`, with the list:

```prompt
Deliver the inputs of <project>'s old folder.
```

Claude reads nothing of the old folder but the listed paths, and copies only the listed files. The code, working files and exhibits there stay where they are. A file or folder marked closed (such as `DO_NOT_OPEN`) stays unopened, even where the list names a file in it, and Claude names it as left closed.

Claude first checks that each listed file is at its path, with its listed size, and reports each that is missing or differs. Then it sorts the files, file by file:

- **Received as it is:** a delivery. Each source becomes a delivery of its own, `raw/<source>/<date>/`.
- **Built by code that is kept:** not a delivery. Once its own raw sources are delivered, it is made by [a build](start-a-build.md). Claude copies nothing of it, and names its code and sources.
- **Built by code that is lost:** a delivery of a source of its own, received from the researcher.
- **How it came is unknown:** Claude asks, and copies nothing of it until you answer.

**Claude will ask you.**

- First, the old folder's path, if you did not give it.
- Then, in one message, for each source, with a proposal: its name; its date; its terms; and its origin, which says how the chair got the files, for example "`<provider>`, via the old folder of `<project>`; converted to .dta by `<researcher>`". Where nobody knows the date, Claude proposes the day it copies the files, and the origin says that the provider's date is unknown.
- For each file whose coming is unknown, which of the groups above it belongs to.

The terms are the researcher's until you confirm them, or give them in the provider's words. Until then the source is [restricted](../data/terms-of-use.md#sources-that-may-not-reach-an-outside-service), whatever the list says. Claude copies nothing until every source has a name, a date, confirmed terms and an origin.

Claude then copies each listed file, untouched and under its own name, into `raw/<source>/<date>/`. The rest is as for [any delivery](add-a-delivery.md): the terms beside the files, the source's row in the data map, and the builds that read it.

**Check.** For each source, Claude shows the number of files and each file's size beside the list's, and the source's row of `datamap.csv`. Then ask Claude to [commit and push](commit-and-push.md) `datamap.csv`.

## Send the researcher the lines

Claude ends with one line per listed file:

```text
<path inside the old folder> -> raw/<source>/<date>/<file>
<path inside the old folder> -> not delivered: <why>
```

A file is not delivered when it was left closed, is missing, its coming is still unknown, or a build is to make it. For that last, once you have [released](release-a-version.md) the version, send:

```text
<path inside the old folder> -> processed/<dataset>/v<N>/<file>
```

**Only you do.** Send the lines to the researcher as they are. In the project, Claude then reads the delivered files instead of the old folder, runs everything and compares the results.

**What can go wrong.** The files are kept as you received them from the old folder, whatever the researcher did to them before. If they were renamed, converted or trimmed, only the origin says so. An input that is not delivered keeps the project's results provisional, and no replication package of the project is made until the project reads every input from the data root.
