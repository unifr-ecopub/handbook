# Test and copy a changed chair program

Nine of the chair's Stata programs live in `project-template/ado/c/`, and that is where they are changed: `chair_use`, `chair_save`, `chair_merge`, `chair_append`, `chair_flow`, `chair_after`, `chair_rstep`, `chair_pystep` and `chair_results`. `data-processing/ado/c/` holds a copy of one of them, `chair_use.ado`, which must stay identical to the template's. `chair_commit.ado` and `chair_fingerprint.ado` are in `data-processing` alone. After a change to a template program, the template's tests must pass; after `chair_use.ado` is copied into `data-processing`, that repo's tests must pass too.

```mermaid
flowchart LR
  A["Change the program in project-template"] --> B["Run the template's tests, in handbook"]
  B --> C{"Is it chair_use.ado?"}
  C -->|"yes"| D["Copy it into data-processing"]
  D --> E["Run the tests of data-processing"]
  E --> F["Push each repo"]
  C -->|"no"| G["Push project-template"]
```

## Change the program in `project-template`

**Ask Claude.** In `project-template`: name the program in `ado/c/` and say what should change.

Never change the copy of `chair_use.ado` in `data-processing` first: it follows the template's.

## Run the template's tests

**Ask Claude.** In `handbook`, which holds the template's tests:

```prompt
Run the tests.
```

**Check.** Claude reports the counts from this line, and says why any case was skipped:

```text
template tests: <n> passed, <n> failed, <n> skipped (results.txt)
```

The R cases need the network, and R at the version that the template's `renv.lock` names. The Python cases need `uv` and, the first time, the network; on Windows they are always skipped. A case that was skipped has not been tested, so Claude gives the count of skipped cases with the result.

**Only you do.** On Windows, the tests skip each R case in batch mode. To run the R cases, start the tests in Stata's window (`cd` to the handbook's `tests` folder, then `do run_tests.do`), with the network on and R at the version that the template's `renv.lock` names.

**Untested on Windows.** Nobody has yet run the R cases this way on a university Windows machine.

## Copy `chair_use.ado` into `data-processing`

Do this only after a change to `chair_use.ado`.

**Ask Claude.** In `data-processing`. Claude copies only when you ask, for example:

```prompt
Copy chair_use.ado from project-template.
```

Then, in `data-processing`:

```prompt
Run the tests.
```

**Check.** Claude gives the count from this line and quotes any failure in full:

```text
data tests: <n> passed, <n> failed (results.txt)
```

Claude never edits a file under `tests/` on its own. A general yes to fix a failure does not allow it either. Claude changes such a file only when you explicitly ask for that change. The one exception: Claude copies a changed file of `code/templates/` into `tests/fixtures/builds/`.

Push each repo only if no test failed. A project made earlier keeps its old copy of the program until its researcher [updates it from the template](../researcher/update-from-the-template.md), because shared code is copied, not linked.
