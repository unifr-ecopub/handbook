# Work on a project with R steps

`master.do` runs R steps as it runs Stata steps.

**Untested on Windows.** Nobody has yet run an R step on a Windows machine.

| Task | Who |
|---|---|
| Install R at the project's version | You |
| Find R on the machine, and restore the R packages | Claude |
| Start a run on Windows | You, in Stata's window |
| Try a step in RStudio | You |

## Add the first R step

**Ask Claude.** In the project:

```prompt
I want to write my first R step.
```

**Claude will ask you.** Before the first R step, Claude asks two things: whether the machine has the R version that `code/templates/r-project/renv.lock` names, and whether the network is on. With your yes, Claude sets the project up for R. From then on, the project's own `renv.lock` names the version.

## Run the project on Windows

On Windows, Claude cannot start a run that needs R or Python: a full run of a project with R or Python steps, a single R or Python step, or an R or Python explore file. A single Stata step and a Stata explore file need neither, and Claude runs them itself.

**Only you do.**

1. In Explorer, double-click `code/master.do`.
2. In Stata's do-file editor, click **Do**.
3. Tell Claude what Stata showed.

For a single step, Claude tells you what to type in Stata's window. Claude still restores the R packages itself.

## Try a step on its own in RStudio

**Only you do.** Open `project.Rproj` in RStudio and run the step line by line. Take results from a full run only.

## When `master.do` says R is not ready

[R steps](../reference/messages-project-run.md#r-steps) quotes each message. Each case has its own fix:

- **R was not found, or is another version.** Claude looks on the machine for the right R. If Claude finds one, it asks whether it may add a line that names this R to your Stata `profile.do`. On Windows, you then close Stata and start the run in a new Stata window. If the machine has no such R, only you install it.
- **The packages are missing,** as in a fresh clone. Claude restores them. The message says to type a command in R: leave that to Claude.
- **The project has no `renv.lock`, or it names no repository called `RENV`.** Claude sets up or repairs the project's R files.

**Untested on Windows.** On Windows, `profile.do` is at `C:/Users/<you>/profile.do`, according to Stata's documentation.

## Add an R package, or take the packages of another date

**Ask Claude.** In the project:

```prompt
Install the R package <name>.
```

Or, for another date:

```prompt
Use the packages of <date>.
```

Claude installs through `renv` and writes the change into `renv.lock`; no step installs a package. For another date, Claude changes only the address from which the packages of that date come, so an old project can keep its package versions. A package of an older date may fail to install on today's R: Claude names it and asks you what to do.

## After a change to the packages

After any change to `renv.lock`, Claude restores the packages once in a fresh copy of the project under `temp/` and checks R there. If the project also has [Python steps](work-with-python-steps.md#after-a-change-to-the-packages), Claude restores Python in the same copy. On Windows, you run that check in Stata's window: Claude tells you what to type. Only then does Claude say that the change works.

**Check.** Claude says what the check showed. Ask Claude to commit the changed `renv.lock` with the step that needs it.
