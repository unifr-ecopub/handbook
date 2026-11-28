# Versions and pins

The data curator releases each dataset in versions, and each project names the version it reads.

## A version

A version is the folder `processed/<dataset>/v<N>/` in the data root. It holds the dataset's `.dta` files and `manifest.txt`. That manifest gives the version's date, its files, and the commit of `data-processing` that the release was made from. Claude releases only with everything committed and pushed, so that commit holds the code that made the files. Released versions never change.

A release writes the manifest last. A folder that has none is a release that stopped part-way, and nothing loads from it.

## A candidate is not a version

```mermaid
stateDiagram-v2
  [*] --> Candidate: a full build on the data curator's machine that ends Run complete and Staged
  Candidate --> Candidate: another such build replaces it
  Candidate --> Version: the curator releases
```

A candidate is a build's finished files. It waits in `intermediate/<dataset>/`, where `staged.txt` lists:

- its files
- the commit checked out when the build ran
- a [fingerprint](../reference/words.md) of the code that made them
- the date

No project can pin a candidate.

## A pin

A pin is a line in a project's `code/pins.do`.

```stata
global pin_<dataset> "v<N>"
global raw_<name> "<source>/<date>"
```

The first line names a dataset's version. The second line names a raw delivery. A hyphen in the dataset's name is written `_` in the pin. A project that was moved in may also hold a provisional line, `global old_<name> "<file or folder>"`, for an input still read from [its old folder](../researcher/move-an-existing-project-in.md#inputs-still-read-from-the-old-folder) until the data curator delivers it. Each name has one line: a second line for the same name stops the run. To change a pin, [ask Claude](../researcher/move-to-a-new-version.md).

## Which version a run read

A run's log shows each pin that the run read, and a line of `chair_use`, the loading command, for each file.

```text
pins.do: <pin> "<value>"
chair_use: <dataset>/<file> v<N>
```

## A version that is wrong

A version found to be wrong stays as it is, so researchers can reproduce old results. The data curator [marks it](../curator/mark-a-wrong-version.md) on its line in the build's `README.md`, with the version to use instead. It loads as before, with no warning.
