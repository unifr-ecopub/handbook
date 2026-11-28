# Test and copy a changed chair program

The chair's Stata programs live in `project-template/ado/c/`, and that is where they are changed: `chair_use`, `chair_save`, `chair_merge`, `chair_append`, `chair_flow`, `chair_after`, `chair_rstep`, `chair_pystep` and `chair_results`. `data-processing/ado/c/` holds a copy of one of them, `chair_use.ado`, which must stay identical to the template's. `chair_commit.ado` and `chair_fingerprint.ado` are in `data-processing` alone. After a change to a template program, the template's tests must pass; after `chair_use.ado` is copied into `data-processing`, that repo's tests must pass too.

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

The R cases need R at the version of the template's `renv.lock`, and the network. The Python cases need `uv` and, the first time, the network; on Windows they are always skipped. A case that was skipped has not been tested, so Claude gives the count of skipped cases with the result.

**Only you do.** On Windows, batch mode skips each R case. To run them, start the tests in Stata's window, with the network on and the R version of the template's `renv.lock`.

**Untested on Windows.** Nobody has yet run the R cases this way on a university Windows machine.

## Copy `chair_use.ado` into `data-processing`

Only after a change to `chair_use.ado`. Claude copies only when you ask, for example in `data-processing`:

```prompt
Copy chair_use.ado from project-template.
```

**Ask Claude.** In `data-processing`:

```prompt
Run the tests.
```

**Check.** Claude gives the count from this line and quotes any failure in full:

```text
data tests: <n> passed, <n> failed (results.txt)
```

Claude never edits a file under `tests/` on its own or on a general yes to fix a failure. It changes one only when you explicitly ask for that change (aside from copying a changed template from `code/templates/` into `tests/fixtures/builds/`).

Push each repo only if no test failed. A project made earlier keeps its old copy of the program, because shared code is copied, not linked.
