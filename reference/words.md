# Words

Each thing on the platform has one name.

| Word | Meaning |
|---|---|
| Repo | One project's code on GitHub, with its history. |
| Template | `project-template`, the repo that starts every project. |
| Clone | Your copy of a repo on your machine. |
| Pull | Bring in what others pushed. |
| Commit | Record the changed files, with a summary. |
| Push | Send your commits to GitHub. |
| `master.do` | The one file that runs a project or a build. |
| Guard | The check that stops `master.do` unless Stata's current folder is the project's `code/`. |
| Step | One `.do`, `.R` or `.py` file that `master.do` runs. |
| Helper | A file of `code/helpers/` that holds what several steps share. A step loads it; it is never run on its own. |
| Full run | A run of every step, from empty working files. |
| Working files | What a step saves in `temp/` for a later step. |
| Explore file | A file that looks at data and changes no result. |
| Exhibit | A table, a figure or a number that code writes for the paper. |
| Data flow page | `code/README.md`: what the last full run read, saved, merged and appended, with keys and counts. See [Read the data flow page](../researcher/read-the-data-flow-page.md). |
| D-number | The number of a choice in `decisions.md`. |
| Data root | The folder of shared data on Dropbox, `chair-research-data`. |
| Delivery | A source's files as received. |
| Build | The code that makes a dataset, a cleaned and shared set of files. |
| Candidate | A build's finished files, before a release. |
| Fingerprint | A value computed from all the code that makes a dataset, the chair's shared programs included, and from the dataset's rows in the data map. It changes when any of these changes. |
| Version | A released copy of a dataset, `v<N>`. It never changes. |
| Pin | A line of `code/pins.do` that names what to read: a version, a delivery or, for a time, an old-folder input. |
| Old folder | The folder that held a project before it was moved in. |
| Pipeline | The code that made an old project's results: its master file, the files that master file runs, and any script run by hand that writes an exhibit of the paper. |
| Data map | `datamap.csv`, which describes each source and each file. |
| Key | The columns that identify a row. |
| Table made by hand | A table that a person made and code cannot rebuild. |
| Review sheet | The Excel file in which an assistant decides cases. |
| Data curator | The person who adds deliveries, releases versions, marks a version that is wrong, assembles replication packages, and looks after the shared repos. Messages and Claude say "curator" for short. |
| Assistant | A person who fills in review sheets, and who may also write a build. |
| Build author | The person who writes a build and makes its choices. |
