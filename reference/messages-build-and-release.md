# Messages of a build, a release and the tests

The messages that a build, a review round and a release print, and who acts after each. `<…>` marks a part that varies. Claude reports these lines.

## How a build ends

```text
Run complete at commit <commit>. Staged in the data root's intermediate/<dataset>/ with staged.txt, <date>: the candidate for release, by release.do in code/ beside builds/.
```

A full run of the build finished on the data curator's machine, and a candidate waits. If it replaced one, the line ends with one more sentence:

```text
It replaced the candidate that was there; no review sheet or hand-made table was touched.
```

```text
Run complete at commit <commit>. Not staged: only the curator's machine, the one whose clone holds curator-machine.txt in its top folder, stages; the finished files are in this build's temp/.
```

A full run of the build finished on a machine that is not [marked as the data curator's](../start/set-up-your-machine.md#mark-the-data-curators-machine). **The build author:** ask Claude to commit and push.

```text
Withdrew the candidate that was waiting in the data root's intermediate/<dataset>/: the files its staged.txt listed, and staged.txt. This run stages a new one when it ends with 'Run complete'; until then nothing is staged for <dataset>.
```

A data curator's build started. If it fails now, no candidate is left.

```text
Failed: the code that makes <dataset> changed while this build ran: <what>. The files the run made may not be what the code as it stands makes, so nothing was staged. Once the code is as it should be, run the whole build again (r(459))
```

If a candidate was waiting, a sentence before the last one says that it was withdrawn when the run began, so nothing is staged. **The data curator:** once nothing else is changing the code, ask for the build again.

A failed step and a single step print the same lines as in [a project run](messages-project-run.md#how-a-run-ends). On the data curator's machine, a failed step of a full run that withdrew a candidate adds one sentence:

```text
Failed: <step> (r(<code>)). The candidate that was waiting in the data root's intermediate/<dataset>/ was withdrawn before the steps ran, so nothing is staged for <dataset> until a full build ends with Run complete.
```

Every other stop after the withdrawal says the same. **The data curator:** once the step is put right, ask for the build again.

## Before a build runs

A build stops with a project's sentence when [the data root was not found](messages-project-run.md#before-anything-runs-the-machine-checks). Unlike a project, a build has opened its dated log before that check, so such a stop leaves one. Each stop in this section comes before the candidate is withdrawn: a candidate that waits stays as it was.

```text
Failed: Stata is in builds/<name>/code, but that folder's name on disk is <folder>: the capitals differ. The dataset is the build folder's name exactly as datamap.csv and the data root know it, so nothing was run, withdrawn or staged. Type cd with the folder builds/<folder>/code, its capitals as they are, or double-click master.do in that folder in Explorer, and run again (r(198))
```

This stop comes before the dated log opens. **The build author:** start the build again from the folder as it is named.

```text
Failed: no commit could be read from this clone: <why>, so this build cannot tell which commit it is made from. No step was run, and nothing was withdrawn or staged. Close any program that has it open, wait until GitHub Desktop or git has finished what it is doing, and run again (r(603))
```

`<why>` says why: its `.git/HEAD` cannot be read; it keeps its branches in git's reftable format, which cannot be read without git; or `ado/c/chair_commit.ado` cannot be run. **The build author:** for the first, close GitHub Desktop, then ask for the build again. For the second, build in a clone made with GitHub Desktop or `git clone`. For the third, discard in GitHub Desktop the change that removed or broke that file.

```text
Failed: this machine is marked as the data curator's (curator-machine.txt in the top folder of this clone), but this build cannot write the data root's processed/ folder, <folder> (r(<code>)). No step was run, and nothing was withdrawn or staged. If this is the data curator's machine, check that the folder processed/ is there in the data root and that Dropbox gives this account the right to edit it; if it is not, delete curator-machine.txt from the top folder of this clone. Then run the whole build again (r(603))
```

**The data curator:** on your own machine, check in Dropbox that `processed/` is there and that you can edit it. On any other machine, delete `curator-machine.txt` from the clone's top folder.

```text
<file> could not be erased (r(<code>)): a full build on the data curator's machine writes it, and erases it at once, to check that the machine can write processed/. Close any program that has it open, and delete it by hand; the build goes on.
```

The build goes on. **The data curator:** delete that one file from `processed/`.

```text
Failed: pins.do stops with an error (r(<code>)): put right the line that is wrong, which the lines above show. No step was run, and nothing was withdrawn or staged; run again (r(198))
Failed: pins.do pins raw/<source>/<date>, which is not in the data root, <folder>. No step was run, and nothing was withdrawn or staged. Check the line in pins.do; if it is right, let Dropbox finish syncing (r(601))
Failed: pins.do pins pin_<name> <version>, and the data root's processed/ (<folder>) holds no dataset of that name. No step was run, and nothing was withdrawn or staged. Check the line in pins.do; if it is right, let Dropbox finish syncing (r(601))
Failed: pins.do pins <dataset> <version>, which has no manifest in the data root (<folder>/manifest.txt), so it is not a released version. No step was run, and nothing was withdrawn or staged. Check the version on its line in pins.do; if it is right, let Dropbox finish syncing (r(601))
```

A line of the build's `pins.do` is wrong, or Dropbox has not yet delivered what it names. **The build author:** have Claude correct the line, or wait for Dropbox, then ask for the build again.

```text
Failed: temp/<file> could not be erased (r(<code>)). It is a file of an earlier run: a step could read it, or it could be staged as this run's, so no step was run, and nothing was withdrawn or staged. Close any program that has it open, or delete it by hand, and run the whole build again (r(603))
```

A full build first empties its own `temp/`. **The build author:** close the program that has the file open, then ask for the build again.

```text
Failed: datamap.csv lists no processed file of <dataset>. No step was run, and nothing was withdrawn or staged: the candidate that may be waiting is as it was. Put the map's rows for <dataset> right (kind processed, name <dataset>/<file>), and run the whole build again (r(198))
```

**The build author:** have Claude add or correct the map's rows.

```text
Failed: intermediate/<dataset>/staged.txt in the data root lists the file <name>, which holds a slash, a backslash, a colon or .. and so could name a file outside that folder: a full build never writes such a name, so the line was changed by hand. No step was run, and nothing was withdrawn or staged. Open staged.txt in that folder and find out who changed it; delete the candidate's files and staged.txt there by hand, and run the whole build again (r(459))
```

**The data curator:** open `staged.txt` in `intermediate/<dataset>/` and find out who changed it, delete the candidate's files and `staged.txt` there yourself, and ask for the build again.

```text
Failed: intermediate/<dataset>/staged.txt in the data root cannot be read (r(<code>)), so this build cannot tell which files there are the candidate's. No step was run, and nothing was withdrawn or staged. Close any program that has it open, and run the whole build again (r(603))
```

**The data curator:** close any program that has the file open, then ask for the build again.

```text
Failed: intermediate/<dataset>/<file>.dta in the data root is not a file of the candidate: no staged.txt there lists it. This build makes a file of that name, so nothing was run and nothing was staged. A hand-made table needs another name: rename it or move it away, and run the whole build again (r(602))
```

Claude does not delete that file. **The data curator:** say whether Claude may rename the file or move it away; it does so only on your yes for that file.

## A review round

```text
Wrote intermediate/<dataset>/<dataset>-review-<n>.xlsx in the data root, with <n> cases: the assistant fills in decision (1, 0 or blank) and note there.
```

**The data curator:** tell the assistant.

```text
Wrote this build's logs/<dataset>-review-<n>.xlsx with <n> cases: this machine cannot write intermediate/<dataset>/ in the data root, so copy the file into that folder; the assistant fills in decision (1, 0 or blank) and note there.
```

**The data curator:** ask Claude to copy the sheet into `intermediate/<dataset>/`, then tell the assistant. Claude copies it if this machine can write that folder; if it cannot, Claude says so.

```text
<n> rows of the sheets in <folder> hold a decision that is not 1, 0 or blank: <sheets and rows>. The assistant corrects them in Excel; then run again.
<n> rows of the sheets in <folder> decide the same case differently (two sheets, a conflicted copy from Dropbox, or one case listed twice): <sheets and rows>. The assistant settles them in Excel; then run again.
```

**The assistant:** correct the sheet in Excel. **The data curator:** ask for the build again.

A third stop names a sheet that lacks a column. The two lines of counts are quoted in [Run a review round](../curator/run-a-review-round.md#apply-the-filled-sheet).

## A release

A release that worked ends with the two lines quoted in [Release a version](../curator/release-a-version.md#ask-claude-to-release-it). Between them, a line may say that the candidate could not be removed:

```text
The candidate could not be removed from <folder>/: <files> remain there. They belong to the candidate released as <dataset> v<N>: do not release them again. Close any program that has them open, then delete them from that folder; or leave them, and the next full build of <dataset> withdraws them.
```

The version is released. **The data curator:** ask Claude to delete those files, which it does only on your yes, or leave them for the next build.

Every refusal ends `Nothing was released.` A refusal that sends you back to the build says what to do, as this one does:

```text
release.do: the code that makes <dataset> is not what it was when the build ran, so the candidate may not be what that code makes. Since the build, a step or another file of builds/<dataset>/code/, a file of ado/, code/build.do, or the rows of <dataset> in datamap.csv or its first line was changed, added or removed; or the build ran with such a change and it was undone since. The logs Stata writes in builds/<dataset>/code/ and the folder builds/<dataset>/code/explore/ do not count; a log under ado/, and a folder named explore anywhere else, do. What to do: put right, or undo, what this sentence names; then run the build's master.do again; then commit and push whatever is not yet committed and pushed, exactly as it is then; then run release.do again. Nothing was released.
```

**The data curator:** ask for the build, then for a commit and push, then for the release.

```text
release.do: <dataset> v<N> is released and cannot be changed. Release the next number. Nothing was released.
```

**The data curator:** ask for the release of the next number. Do not ask for a build: it would replace a candidate that waits.

```text
release.do: <dataset> v<N> is the highest released version, so the next version is v<N+1>, and a release takes the next number only. Run release.do again with v<N+1>. Nothing was released.
release.do: no version of <dataset> is released yet, so this release is v1, and a release takes the next number only. Run release.do again with v1. Nothing was released.
```

**The data curator:** ask for the release under the number the sentence names.

```text
This machine is not marked as the data curator's: the top folder of this clone, <folder>, holds no curator-machine.txt, the file that marks the data curator's machine, and only that machine releases. Release on the data curator's machine; if this is it, that file is written there on the data curator's word, and release.do is run again. Nothing was released.
```

**The data curator:** release from your own machine. If this is it, [mark it](../start/set-up-your-machine.md#mark-the-data-curators-machine) first.

```text
release.do: the data root has no folder processed/ on this machine (<folder>), so release.do cannot tell which versions are released, and writes nothing. Let Dropbox finish syncing, or check that chair-research-data.txt in your home folder names the data root; then run release.do again. Nothing was released.
```

**The data curator:** wait until Dropbox shows the data root synced, then ask for the release again.

```text
release.do: no commit could be read from this copy of data-processing: <why>. The manifest of a version names the commit checked out when it is released, so a release needs a normal clone, made with GitHub Desktop or git clone, with its code committed there: release from the data curator's clone of data-processing. Nothing was released.
```

`<why>` says why: it has no `.git` folder; it is a git worktree; it keeps its branches in git's reftable format; its `.git/HEAD` cannot be read; no commit of 40 hexadecimal characters is checked out in it; or `ado/c/chair_commit.ado` cannot be run. **The data curator:** release from a clone made with GitHub Desktop or `git clone`.

```text
release.do: nothing is staged for <dataset>: <folder>/ holds no staged.txt. A full run of the build's master.do on the data curator's machine stages its files there. What to do: put right, or undo, what this sentence names; then run the build's master.do again; then commit and push whatever is not yet committed and pushed, exactly as it is then; then run release.do again. Nothing was released.
```

**The data curator:** ask for the build, then for a commit and push of any uncommitted or unpushed changes exactly as they stand then, then for the release.

```text
release.do: the map's row for <dataset>/<file> does not name its <fields> (blank, or unknown): a release needs the key and the terms of use. Nothing was released.
```

**The data curator:** give Claude the missing fields. Because a dataset's rows in `datamap.csv` count as part of the code that makes it, ask for the build again, then for a commit and push, before the release.

```text
release.do: <key> does not identify the rows of <dataset>/<file>, or is missing in some. Nothing was released.
```

The fault is in the build. **The build author:** correct the step with Claude.

## The tests

The tests end with a line of counts, quoted in [Test and copy a changed chair program](../curator/test-a-changed-chair-program.md).
