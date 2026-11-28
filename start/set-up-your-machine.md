# Set up your machine

Do this once per machine. At the end, a full run of your first repo ends `Run complete`. A repo is one project's code on GitHub, and a full run runs all of it.

**Untested on Windows.** Nobody has yet done these steps on a university machine, or checked that each program installs without administrator rights.

## Before you start: what the data curator arranges

- **GitHub.** If you have no GitHub account yet, make one on github.com and send its user name to the data curator. The data curator [adds you](../curator/manage-repos-and-people.md#add-a-member) to the chair's organisation. GitHub emails you an invitation: open its link and accept.
- **The data root,** the one folder of shared data, `chair-research-data`. Your machine needs it as a folder that Dropbox syncs.
- **A Claude account.**
- **The name of your first repo.** For a researcher, it is a practice project.

How members receive the data root and the Claude account is not yet decided: ask the data curator.

## Install the programs and sign in

1. Install Stata 18 or later. IT has it.
2. Install GitHub Desktop, and sign in with your GitHub account.
3. Install Git for Windows, and keep the choices that its installer proposes. Claude needs it for git.
4. Install Claude Code, as the desktop app or for the command line. Sign in with the Claude account.

The data root needs Dropbox's own program, not its website. Only [a project with R steps](../researcher/work-with-r-steps.md) needs R and RStudio, and only [a project with Python steps](../researcher/work-with-python-steps.md) needs `uv` (`uv` itself fetches Python).

## Clone your first repo

A clone is your own copy of a repo, on your machine. To clone your first repo:

1. In GitHub Desktop, choose **File › Clone Repository** and pick the repo.
2. Set **Local Path** to a folder that does not sync, such as `C:/Users/<you>/GitHub/<project>`.
3. Click **Clone**.

A folder whose path contains `Dropbox` or `OneDrive` syncs. Nobody has checked whether a university machine also syncs `Documents` and `Desktop`, so avoid both.

[Claude clones each further project](../researcher/start-or-get-a-project.md). If you are the data curator, keep your clones of `data-processing`, `project-template` and `handbook` in one folder, and each project you package beside them or one folder further down: the tests and two routines look for them there.

## Open your first session and answer the trust question

1. Open a session on the clone's top folder, the one you set as **Local Path**. In Claude Code's desktop app, open the folder in the **Code** tab. In a terminal, type `claude` in the folder.
2. Claude Code asks whether you trust this folder. Accept. If you do not accept, Claude Code ignores the repo's permission rules. The question comes the first time you open each clone.
3. Choose Auto mode, in which Claude Code does not ask for your permission before each command. In the app, pick **Auto** in the mode selector under the prompt box. In a terminal, press Shift+Tab until `auto mode on` shows.

Step 3 follows Claude Code's documentation. Nobody has tested it yet. If **Auto** is missing, tell the data curator.

## Let Claude check the machine and run everything

The rest of this section is for a project. In `data-processing`, tell Claude that the machine is new and give it the data root's full path: Claude writes the path into the data-root file.

**Ask Claude.** In your first repo:

```prompt
This is my first time on this computer.
```

Claude checks each requirement one at a time: git, Stata, the data root and, where the project uses them, R, Python (`uv` and the project's packages) and the project's [old folder](../reference/words.md). It stops at the first requirement that is not met, and says who puts it right. Where `stata-se` is not found, Claude looks in Stata's usual folder before it asks you.

**Claude will ask you.** The full path of the data root, the first time on a machine. Claude writes it into [the data-root file](../data/data-root.md) in your home folder. If the project still reads inputs from an old folder, Claude also asks for that folder's path on this machine and writes it into `old-data-folder.txt`. If this machine has no copy of the old folder, Claude stops (see [Inputs still read from the old folder](../researcher/move-an-existing-project-in.md#inputs-still-read-from-the-old-folder)).

**Only you do.**

- In Explorer, open `chair-research-data`, click the address bar, copy the path, and give it to Claude.
- Install what Claude names, keeping the choices its installer proposes, and say when it is done. Claude runs no installer, even if you ask: whatever needs an installer, administrator rights or a sign-in is yours.

Claude then runs one example file for each language the project uses, to test the machine, and then runs everything.

**Check.** Each example run ends `Step complete`, the full run ends `Run complete`, and no file in your clone changed. If [exhibits](../reference/words.md) changed, Claude names them before any commit.

On Windows, [you start the run yourself](../researcher/work-with-r-steps.md#run-the-project-on-windows) if the repo has R or Python steps.

## Mark the data curator's machine

Only one machine stages candidates and releases versions: the data curator's. It is the machine whose clone of `data-processing` holds the file `curator-machine.txt` in its top folder. Git does not carry that file, so the file marks that one machine alone. On every other machine a full build stages nothing and `release.do` refuses.

**Ask Claude.** The data curator, on their own machine, in `data-processing`:

```prompt
This is the data curator's machine.
```

Claude writes `curator-machine.txt` only when the data curator asks, and never because a build or a release asks for it. From then on, every full build on this machine first checks that it can write to the data root's `processed/` folder, and stops before any step if it cannot.

**Only you do.** When you move to another machine, delete `curator-machine.txt` from the old clone's top folder before Claude marks the new one.

Later, if a run stops before any step with a message about the machine, such as [the data root was not found](../reference/messages-project-run.md#before-anything-runs-the-machine-checks), tell Claude what it says.

Next: for a researcher, [Your first day](first-day.md); for the data curator, [Commit and push as the data curator](../curator/commit-and-push.md).
