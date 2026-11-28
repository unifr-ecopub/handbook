# The data root

The data root is the one folder that holds the chair's shared data: `chair-research-data`, on Dropbox. [The data curator arranges access](../start/set-up-your-machine.md#before-you-start-what-the-data-curator-arranges).

Each machine names the data root's place in the data-root file: `chair-research-data.txt` in the home folder, `C:/Users/<you>/`. The file has one line, the data root's full path on that machine.

## The three folders

![The three folders of the data root: raw, intermediate and processed, each with who writes it](../assets/data-root.svg)

| Folder | Holds | Who writes |
|---|---|---|
| `raw/<source>/<date>/` | A delivery: a source's files as the provider sent them. | The data curator, or Claude on the data curator's machine when the data curator asks: they copy a delivery in untouched and write the `README.md` that states the terms, in `raw/<source>/`. Nobody edits a delivered file. |
| `intermediate/<dataset>/` | A build's candidate and review sheets, and any table made by hand for the build. | A build, an assistant in Excel, a member by hand, or Claude when asked to copy a table there, or to copy, move or rename a review sheet. |
| `intermediate/<project>/` | Tables made by hand for one project. | A member by hand, or Claude with the member's yes. |
| `processed/<dataset>/v<N>/` | A released version: `.dta` files and `manifest.txt`. | A release, on the data curator's machine. |

Members can view `raw/` and `processed/` but cannot edit them. Every member can write `intermediate/`.

Nobody has tested these access rights yet: the Dropbox team account is not yet set up.

A project writes one thing into the data root: a table made by hand for that project. Its working files, logs and exhibits stay [in its clone](../reference/folders.md#a-project).
