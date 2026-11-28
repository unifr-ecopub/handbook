# Work on a project with Python steps

`master.do` runs Python steps as it runs Stata and R steps. `uv` is the program that fetches Python and the project's Python packages.

**Untested on Windows.** Nobody has yet run a Python step through `master.do` on a Windows machine.

| Task | Who |
|---|---|
| Install `uv` | You (or IT) |
| Fetch Python and restore the packages | Claude |
| Start a run on Windows | You, in Stata's window |
| Try a step in an editor | You |

## Add the first Python step

**Ask Claude.** In the project:

```prompt
I want to write my first Python step.
```

**Claude will ask you.** Whether the network is on: `uv` downloads Python and the packages into `.venv/`, which takes a few minutes. If `uv` is not on your machine, Claude also asks whether you will install it, and gives you the command for your system. You install no Python yourself: `uv` fetches the version that `.python-version` names.

With your yes, Claude copies `.python-version`, `pyproject.toml` and `uv.lock` from `code/templates/py-project/` into the project's top folder and runs `uv sync --frozen`. Claude then adds any further packages that the step imports, writes the step, and runs it through `master.do`.

**Only you do.** If `uv` is missing, run the install command that Claude gives you, in a terminal of your own, or ask IT to install `uv`. If Claude still cannot find `uv` afterwards, close Claude Code and open it again.

**Check.** The step ends `Step complete`. Ask Claude to commit `.python-version`, `pyproject.toml` and `uv.lock` with the step (git ignores `.venv/`).

## Run the project on Windows

On Windows, Claude cannot start a run that needs Python: [you start it yourself](work-with-r-steps.md#run-the-project-on-windows), in Stata's window. Claude still restores the Python packages itself.

## Try a step on its own in an editor

**Only you do.** Choose the project's `.venv` Python as the interpreter in your editor (`.venv/bin/python`, or `.venv/Scripts/python.exe` on Windows) and run the step there. Running a step outside `master.do` overwrites its exhibits, so take results from a full run of `master.do` only.

## When master.do says Python is not ready

Every run that needs Python (a full run of a project with Python steps, a single Python step, a Python explore file) checks `.python-version`, `uv.lock` and `.venv/` before it runs any step. [Python steps](../reference/messages-project-run.md#python-steps) quotes each message. Tell Claude what the run says. Each case has its own fix:

- **The packages are missing or out of date,** as in a fresh clone or after a pull. Claude runs `uv sync --frozen`, which fetches Python and the packages into `.venv/`. If `uv` is missing, you or IT install `uv` first.
- **The project has no `uv.lock`.** Claude copies the starter files from `code/templates/py-project/` and fetches the packages into `.venv/`.
- **The project has no `.python-version`.** Claude runs `git status`. If it lists the file as deleted or changed, discard that change in GitHub Desktop. Otherwise Claude copies that one file again from `code/templates/py-project/`.
- **`.python-version` names a Python older than 3.11.** Claude asks which version to use, and updates `.python-version`, `pyproject.toml` and `uv.lock`. It then fetches the packages again and runs [the fresh-copy check](#after-a-change-to-the-packages).

## Add or remove a Python package, or take the packages of another date

**Ask Claude.** In the project:

```prompt
Install the Python package <name>.
```

Or, for another date:

```prompt
Use the packages of <date>.
```

Claude installs through `uv`; no step installs a package. Claude adds each package's name to `pyproject.toml` without a version number. The project has one date, `exclude-newer` in `pyproject.toml`: each package comes in the version current on that date, and `uv.lock` records it.

- Tell Claude if a step stops with `No module named '<name>'`, or if `pandas` reports a missing optional dependency (such as `jinja2`, `openpyxl` or `pyarrow`).
- If you ask for one exact version, Claude sets that version, and tells you that the package no longer follows the project's date.
- Claude also removes a package that no step imports any more.

For another date, Claude changes `exclude-newer`, and updates `uv.lock` and `.venv/`. A package of an older date may fail to install on the project's Python. Claude names the package, and asks before it changes Python's version in both `.python-version` and `pyproject.toml` (`requires-python`). Nobody has tested this yet.

## After a change to the packages

After any change to `pyproject.toml` or `uv.lock`, Claude runs the fresh-copy check before it says that the change works: `uv.lock` alone must restore the packages.

Claude copies the files git would commit, your change included, into a fresh folder under `temp/`, along with `old-data-folder.txt` if `code/pins.do` still holds an `old_` line. In that copy, Claude runs `uv sync --frozen` and `master.do`'s Python check. If the project also has [R steps](work-with-r-steps.md#after-a-change-to-the-packages), Claude restores R in the same copy. On Windows, Claude makes the copy and runs the sync. You then run that check in Stata's window, as Claude tells you, and tell Claude how it ended.

**Check.** Claude reports the packages and their versions from `uv.lock`, the date, and what the fresh-copy check showed. Ask Claude to commit `pyproject.toml`, `uv.lock` and `.python-version` with the step that needs them.

**Untested on Windows.** Nobody has yet tested the fresh-copy check in Stata's window.
