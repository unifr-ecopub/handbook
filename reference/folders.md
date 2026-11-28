# Folders

The layout of a project, of `data-processing` and of a replication package. [The data root](../data/data-root.md) has its own page.

## A project

```plaintext
<project>/
├── README.md
├── AGENTS.md              the rules for Claude
├── CLAUDE.md              loads AGENTS.md and names the skills
├── .claude/               the skills, the Stata, R and Python conventions, the settings
├── checklist.md           the items of a review
├── decisions.md           the scientific choices
├── code/
│   ├── master.do          runs everything
│   ├── pins.do            the versions and deliveries to read
│   ├── README.md          the data flow page, written by each full run
│   ├── dataprep/          steps that save working files
│   ├── analysis/          steps that write exhibits
│   ├── explore/           explore files
│   ├── helpers/           what several steps share
│   ├── legacy/            old code kept as a record after a move-in (never run)
│   └── templates/
├── ado/                   Stata packages and the chair's programs
├── docs/                  notes and sources (published work as a link only)
├── paper/
│   ├── draft/             the manuscript
│   ├── presentation/      slides
│   └── results/           exhibits and the results page
├── replication/           the README of a future package
├── temp/                  working files
└── logs/                  a dated log per run
```

A project with R steps also holds `renv.lock` (and its `renv/` files) at the top. A project with Python steps holds `.python-version`, `pyproject.toml` and `uv.lock`.

Git ignores:

- `temp/` and `logs/`
- `renv/library/`
- `.venv/` and Python cache files
- `old-data-folder.txt` (the path of the old project's folder on this machine)
- compiled PDFs in `paper/draft/` and `paper/presentation/`
- data files

Only code writes `paper/results/`, `code/README.md` and `temp/`. A full run first empties `temp/` and `paper/results/`.

## data-processing

```plaintext
data-processing/
├── datamap.csv            the data map
├── docs/                  the data map as pages, rebuilt by GitHub
├── builds/<dataset>/      one build
│   ├── README.md          what it reads, and one line per version
│   ├── decisions.md       the build author's choices
│   ├── checklist.md       the list for a look at a candidate
│   └── code/, temp/, logs/
├── code/
│   ├── build.do           what every build runs
│   └── release.do         releases a candidate
├── ado/                   the chair's programs
└── tests/
```

The repo holds no data. Nobody edits `docs/`: it shows [the data map as pages](../data/data-map.md#the-map-as-pages).

## A replication package

```plaintext
<project>-replication/
├── README.md              the journal's README, filled in
├── code/, paper/, ado/    the project, as committed
├── builds/<dataset>/      the code that made each version
└── data/
    ├── raw/               the deliveries that may be shared
    ├── intermediate/      decisions and tables made by hand
    └── processed/         the versions that may be shared
```

In a package, the data root is the folder `data/`. A replicator sets no path.

A package holds no `CLAUDE.md`, no `AGENTS.md` and no `.claude/`: Claude [leaves them out](../curator/assemble-a-replication-package.md#what-the-package-removes-and-keeps). A project's `.gitattributes` also leaves them out of any archive of its repo, such as GitHub's **Download ZIP**; a clone keeps them.
