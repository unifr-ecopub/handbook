/*
  The Python cases: do py_tests.do <tests folder>, from run_tests.do, after the R cases. A toy
  project with one Python step, made from the template like the others, with the starter files of
  code/templates/py-project/ at its top and its data root in data/ inside it. Its packages are put
  into .venv/ once with  uv sync --frozen , which needs uv and, the first time, the network. Where
  uv is not found or the sync fails, each case writes TEST SKIP. On Windows Python does not run in
  Stata's batch mode: there too each case writes TEST SKIP.
*/
args here
local W "`here'/_t"
local R "`W'/data"
local out "`here'/results.txt"
local rec "`here'/record.do"
local tmpl = substr("`here'", 1, strrpos(substr("`here'", 1, strrpos("`here'", "/") - 1), "/")) + "project-template"
local pycases H86 H87 H100 H101 H103 H123 H124 H125 H126 H127 H128 H129 H130 H131 H132 H133 H134 H135 H136 H137
local P "`W'/py"
local C "`P'/code"
quietly do "`here'/copytree.do" "`tmpl'" "`P'"
quietly do "`here'/copytree.do" "`R'" "`P'/data"
foreach f in pyproject.toml uv.lock .python-version {
    copy "`tmpl'/code/templates/py-project/`f'" "`P'/`f'", replace
}
* A clone of the same project whose packages are never installed (H127, H128): no .venv/.
local N "`W'/pnone"
quietly do "`here'/copytree.do" "`P'" "`N'"
mata: f = st_local("N") + "/code/master.do"; s = cat(f); for (k = 1; k <= rows(s); k++) s[k] = substr(s[k], 1, 12) == "local steps " ? "local steps " + "analysis/01_pyflow.py" : s[k]; unlink(f); fh = fopen(f, "w"); for (k = 1; k <= rows(s); k++) fput(fh, s[k]); fclose(fh)
local why ""
if c(os) == "Windows" local why "Python does not run in Stata's batch mode on Windows"
else {
    capture erase "`W'/uvsync.txt"
    shell cd "`P'" && uv sync --frozen > "`W'/uvsync.txt" 2>&1 && echo synced >> "`W'/uvsync.txt"
    mata: st_local("ok", strofreal(fileexists(st_local("W") + "/uvsync.txt") ? anyof(cat(st_local("W") + "/uvsync.txt"), "synced") : 0))
    if !`ok' local why "uv sync --frozen did not finish (see _t/uvsync.txt): check that uv is installed and that this machine reaches the network"
}
if "`why'" != "" {
    tempname fh
    foreach id of local pycases {
        file open `fh' using "`out'", write text append
        file write `fh' "TEST SKIP `id': `why'" _n
        file close `fh'
        display as text "TEST SKIP `id': `why'"
    }
    exit
}
quietly do "`here'/setpin.do" "`C'/pins.do" pin_toy v1
quietly do "`here'/setpin.do" "`C'/pins.do" raw_toy toy-raw/2026-01-01
* A step begins with the lines of code/templates/step.py up to the line that marks it as a template.
mata: t = cat(st_local("C") + "/templates/step.py"); m = selectindex(strpos(t, "raise SystemExit(" + char(34) + "templates/step.py is a template") :== 1); st_local("m", strofreal(rows(m) == 1 ? m[1] : 0))
if "`m'" == "0" {
    display as error "The line that marks code/templates/step.py as a template was not found: py_tests.do takes the lines above it."
    exit 459
}
mata: q = char(34); b = "import pandas as pd" \ ("d = chair_use(" + q + "toy/toy" + q + ")") \ ("w = pd.read_csv(P.raw_toy / " + q + "weights.csv" + q + ")")
mata: b = b \ ("chair_save(w[w[" + q + "ctn" + q + "] <= 20], P.temp / " + q + "phalf.dta" + q + ", key=[" + q + "ctn" + q + "])")
mata: b = b \ ("d = d.sort_values(" + q + "ctn" + q + ", ascending=False).reset_index(drop=True)")
mata: b = b \ ("m = chair_merge(d, P.temp / " + q + "phalf.dta" + q + ", type=" + q + "1:1" + q + ", on=[" + q + "ctn" + q + "], expect=[" + q + "both" + q + ", " + q + "left_only" + q + "], keep=[" + q + "both" + q + ", " + q + "left_only" + q + "], note=" + q + "Python list." + q + ")")
mata: b = b \ ("assert list(m[" + q + "ctn" + q + "]) == list(d[" + q + "ctn" + q + "])")
mata: b = b \ ("m3 = chair_merge(w[w[" + q + "ctn" + q + "] <= 20], d, type=" + q + "1:1" + q + ", on=[" + q + "ctn" + q + "], expect=[" + q + "both" + q + ", " + q + "right_only" + q + "], keep=" + q + "both" + q + ")")
mata: b = b \ ("assert str(m3[" + q + "weight" + q + "].dtype) == " + q + "int64" + q + ", m3[" + q + "weight" + q + "].dtype")
mata: b = b \ ("a = chair_append(P.temp / " + q + "phalf.dta" + q + ", P.temp / " + q + "phalf.dta" + q + ")") \ "assert len(a) == 40"
mata: b = b \ ("chair_save(m, P.temp / " + q + "pmerged.dta" + q + ", key=[" + q + "ctn" + q + "])")
* A whole number near 2^53 and a column named _chair_l keep their values; a categorical key of the
* using side keeps its values; a file name with a tab does not break the run's records; a reader
* of chunks is read.
mata: b = b \ ("big = pd.DataFrame({" + q + "ctn" + q + ": [1], " + q + "account" + q + ": [9007199254740993], " + q + "_chair_l" + q + ": [61]})")
mata: b = b \ ("mb = chair_merge(big, pd.DataFrame({" + q + "ctn" + q + ": [1, 2]}), type=" + q + "1:1" + q + ", on=" + q + "ctn" + q + ", expect=[" + q + "both" + q + ", " + q + "right_only" + q + "], keep=" + q + "both" + q + ")")
mata: b = b \ ("assert int(mb.at[0, " + q + "account" + q + "]) == 9007199254740993 and int(mb.at[0, " + q + "_chair_l" + q + "]) == 61, mb")
* Kept unmatched using rows leave the column missing there: it becomes Int64 and keeps the value.
mata: b = b \ ("mo = chair_merge(big, pd.DataFrame({" + q + "ctn" + q + ": [1, 2]}), type=" + q + "1:1" + q + ", on=" + q + "ctn" + q + ", expect=[" + q + "both" + q + ", " + q + "right_only" + q + "])")
mata: b = b \ ("assert str(mo[" + q + "account" + q + "].dtype) == " + q + "Int64" + q + " and int(mo.loc[mo[" + q + "ctn" + q + "] == 1, " + q + "account" + q + "].iloc[0]) == 9007199254740993, mo")
mata: b = b \ ("mc = chair_merge(pd.DataFrame({" + q + "k" + q + ": pd.Categorical([" + q + "a" + q + "])}), pd.DataFrame({" + q + "k" + q + ": pd.Categorical([" + q + "b" + q + "])}), type=" + q + "1:1" + q + ", on=" + q + "k" + q + ", expect=[" + q + "left_only" + q + ", " + q + "right_only" + q + "])")
mata: b = b \ ("assert sorted(str(v) for v in mc[" + q + "k" + q + "]) == [" + q + "a" + q + ", " + q + "b" + q + "], mc")
mata: b = b \ ("chair_save(mb, P.temp / " + q + "tab" + char(92) + "tfile.pkl" + q + ", key=" + q + "ctn" + q + ")")
mata: b = b \ ("with chair_use(" + q + "toy/toy" + q + ", chunksize=2) as chunks:") \ ("    assert len(next(iter(chunks))) == 2")
* An append of a file whose name holds a tab: the page is still written.
mata: b = b \ ("pd.DataFrame({" + q + "ctn" + q + ": [1]}).to_pickle(P.temp / " + q + "with" + char(92) + "ttab.pkl" + q + ")") \ ("chair_append(P.temp / " + q + "with" + char(92) + "ttab.pkl" + q + ", P.temp / " + q + "with" + char(92) + "ttab.pkl" + q + ")")
mata: s = t[1..m[1] - 1] \ b; f = st_local("C") + "/analysis/01_pyflow.py"; if (fileexists(f)) unlink(f); fh = fopen(f, "w"); for (k = 1; k <= rows(s); k++) fput(fh, s[k]); fclose(fh)
mata: s = t[1..m[1] - 1] \ ("import pandas as pd") \ ("chair_save(pd.DataFrame({" + q + "ctn" + q + ": [1, 1]}), P.temp / " + q + "explore" + q + " / " + q + "dup.dta" + q + ", key=[" + q + "ctn" + q + "])"); f = st_local("C") + "/explore/01_pydup.py"; if (fileexists(f)) unlink(f); fh = fopen(f, "w"); for (k = 1; k <= rows(s); k++) fput(fh, s[k]); fclose(fh)
mata: s = t[1..m[1] - 1] \ ("chair_merge(chair_use(" + q + "toy/toy" + q + "), P.temp / " + q + "phalf.dta" + q + ", type=" + q + "1:1" + q + ", on=[" + q + "ctn" + q + "], expect=[" + q + "both" + q + "])"); f = st_local("C") + "/explore/02_pybad.py"; if (fileexists(f)) unlink(f); fh = fopen(f, "w"); for (k = 1; k <= rows(s); k++) fput(fh, s[k]); fclose(fh)
mata: s = t[1..m[1] - 1] \ "import pandas as pd" \ ("chair_merge(pd.DataFrame({" + q + "side" + q + ": [1]}), pd.DataFrame({" + q + "side" + q + ": [2]}), type=" + q + "1:1" + q + ", on=" + q + "side" + q + ", expect=[" + q + "left_only" + q + ", " + q + "right_only" + q + "])"); f = st_local("C") + "/explore/03_pyside.py"; if (fileexists(f)) unlink(f); fh = fopen(f, "w"); for (k = 1; k <= rows(s); k++) fput(fh, s[k]); fclose(fh)
mata: s = t[1..m[1] - 1] \ "import pandas as pd" \ ("ap = chair_append(pd.DataFrame({" + q + "ctn" + q + ": [1], " + q + "account" + q + ": [9007199254740993]}), pd.DataFrame({" + q + "ctn" + q + ": [2]}))") \ ("assert str(ap[" + q + "account" + q + "].dtype) == " + q + "Int64" + q + " and int(ap.at[0, " + q + "account" + q + "]) == 9007199254740993, ap") \ ("print(" + q + "append: whole numbers kept" + q + ")"); f = st_local("C") + "/explore/04_pyappend.py"; if (fileexists(f)) unlink(f); fh = fopen(f, "w"); for (k = 1; k <= rows(s); k++) fput(fh, s[k]); fclose(fh)
mata: s = cat(st_local("C") + "/master.do"); s = subinstr(s, `"local steps """', "local steps analysis/01_pyflow.py"); unlink(st_local("C") + "/master.do"); fh = fopen(st_local("C") + "/master.do", "w"); for (k = 1; k <= rows(s); k++) fput(fh, s[k]); fclose(fh)

* ---- A Python step on the data flow page ---------------------------------------------------------
* A left join keeps the master's row order, as pandas' does; the page shows the saves, the merges
* and the append in master and using words.
sleep 1100
quietly cd "`C'"
capture noisily do master.do
local rc = _rc
quietly cd "`here'"
mata: s = cat(st_local("C") + "/README.md"); st_local("ok", strofreal(sum(s :== "| phalf | [01\_pyflow](analysis/01_pyflow.py) | ctn | 20 |") == 1 & sum(s :== "| pmerged | [01\_pyflow](analysis/01_pyflow.py) | ctn | 26 |") == 1 & sum(s :== "| [01\_pyflow](analysis/01_pyflow.py) · 1:1 on ctn<br>master: toy/toy<br>using: phalf | 20 | 6 | 0 |") == 1 & sum(s :== "| [01\_pyflow](analysis/01_pyflow.py)<br>master: phalf<br>using: phalf | 20 | 20 |") == 1))
mata: q = st_local("P") + "/logs/qa/01_pyflow_merge1.csv"; st_local("ok", strofreal(strtoreal(st_local("ok")) & (fileexists(q) ? sum(strpos(cat(q), "master only") :> 0 :& strpos(cat(q), "Python list.") :> 0) == 6 : 0)))
mata: s = cat(st_local("C") + "/README.md"); st_local("ok", strofreal(strtoreal(st_local("ok")) & sum(s :== "| 1 file, name built at run time | [01\_pyflow](analysis/01_pyflow.py) | ctn | 1 |") == 1))
do "`rec'" "`out'" H86 "a Python step's chair_save and chair_merge and chair_append are rows of the data flow page and chair_merge keeps values and types and column names and a tab in a file name and a reader of chunks pass" 0 `=`rc' + 1000 * !`ok''
* chair_save refuses a key that repeats, and chair_merge an outcome expect does not allow.
local said2 1
foreach f in 01_pydup 02_pybad {
    sleep 1100
    quietly cd "`C'"
    log using "`W'/h87.log", text name(h87) replace
    capture noisily do master.do explore/`f'.py
    log close h87
    quietly cd "`here'"
    global t_want = cond("`f'" == "01_pydup", "chair_save: ctn does not identify a row of dup.dta: a value repeats or is missing", "chair_merge: 6 rows are left_only, which expect does not allow")
    global t_without ""
    quietly do "`here'/logsays.do" "`W'/h87.log"
    local s1 = `said'
    global t_want "Failed: explore/`f'.py"
    quietly do "`here'/logsays.do" "`W'/h87.log"
    local said2 = `said2' & `s1' & `said'
}
mata: st_local("nofile", strofreal(!fileexists(st_local("P") + "/temp/explore/dup.dta") & fileexists(st_local("P") + "/temp/explore/02_pybad_merge1.csv")))
do "`rec'" "`out'" H87 "in Python chair_save refuses a key that repeats and chair_merge lists the unmatched rows and then refuses an outcome expect does not allow" 1 `=`said2' & `nofile''
global t_want ""
* A key named side, the name of the list's own column, stays in the list.
sleep 1100
quietly cd "`C'"
capture noisily do master.do explore/03_pyside.py
local rc = _rc
quietly cd "`here'"
mata: q = st_local("P") + "/temp/explore/03_pyside_merge1.csv"; st_local("ok", strofreal(fileexists(q) ? rows(cat(q)) == 3 & cat(q)[1] == "side,_side,note" & substr(cat(q)[2], 1, 2) == "1," : 0))
do "`rec'" "`out'" H100 "a Python chair_merge on a key named side keeps the key in its list" 0 `=`rc' + 1000 * !`ok''
* The full run above appended a file whose name holds a tab, and still wrote its page.
mata: s = cat(st_local("C") + "/README.md"); st_local("ok", strofreal(sum(s :== "| [01\_pyflow](analysis/01_pyflow.py)<br>master: a file built at run time<br>using: a file built at run time | 1 | 1 |") == 1))
do "`rec'" "`out'" H101 "a Python chair_append of a file whose name holds a tab leaves the page whole" 1 `ok'
global t_want ""
* An append where one input lacks a whole-number column keeps its values: Int64, not a float.
sleep 1100
quietly cd "`C'"
log using "`W'/h103.log", text name(h103) replace
capture noisily do master.do explore/04_pyappend.py
local rc = _rc
log close h103
quietly cd "`here'"
global t_want "append: whole numbers kept"
global t_without ""
quietly do "`here'/logsays.do" "`W'/h103.log"
do "`rec'" "`out'" H103 "a Python chair_append keeps a whole number that another input lacks the column for" 0 `=`rc' + 1000 * !`said''
global t_want ""

* ---- A Python step that fails, quits or is killed after an earlier success -----------------------
* A second step writes its table through new_file(), then stops: master.do must still say
* Failed: <step>, and leave no done-file.
mata: f = st_local("P") + "/code/master.do"; s = cat(f); for (k = 1; k <= rows(s); k++) s[k] = substr(s[k], 1, 12) == "local steps " ? "local steps " + "analysis/01_pyflow.py analysis/02_pytab.py" : s[k]; unlink(f); fh = fopen(f, "w"); for (k = 1; k <= rows(s); k++) fput(fh, s[k]); fclose(fh)
local done "`P'/temp/py_step.done"
local tab "`P'/paper/results/tables/02_pytab.tex"
local n 123
foreach kind in raise quit kill twice {
    quietly do "`here'/pystep.do" "`P'" analysis/02_pytab.py tab
    sleep 1100
    quietly cd "`C'"
    capture noisily do master.do analysis/02_pytab.py
    local rc0 = _rc
    quietly cd "`here'"
    quietly do "`here'/pystep.do" "`P'" analysis/02_pytab.py `kind'
    sleep 1100
    quietly cd "`C'"
    log using "`W'/h`n'.log", text name(h`n')
    capture noisily do master.do analysis/02_pytab.py
    local rc = _rc
    log close h`n'
    quietly cd "`here'"
    mata: s = cat(st_local("W") + "/h`n'.log"); f = select(s, substr(s, 1, 7) :== "Failed:"); st_local("said", strofreal(rows(f) == 1 ? f[1] == "Failed: analysis/02_pytab.py (r(" + st_local("rc") + "))" : 0))
    global t_want = cond("`kind'" == "raise", "RuntimeError: a failure inside the Python script", cond("`kind'" == "twice", "refusing to overwrite 02_pytab.tex: an exhibit is written once per run", "analysis/02_pytab.py did not finish; Python's own message is in the stderr part of its output above"))
    global t_without ""
    quietly do "`here'/logsays.do" "`W'/h`n'.log"
    capture confirm file "`tab'"
    local made = !_rc
    capture confirm file "`done'"
    local got`n' = (`rc' == 0) + 1000 * (`rc0' != 0 | !`said' | !`made' | !_rc | !`nsaid')
    local n = `n' + 1
}
quietly do "`here'/pystep.do" "`P'" analysis/02_pytab.py tab
do "`rec'" "`out'" H123 "a Python step that raises an error stops the run with Failed and its name and Python's message and no done-file after the same step succeeded" 0 `got123'
do "`rec'" "`out'" H124 "a Python step that quits with status 0 after writing its table stops the run with Failed and its name and no done-file after the same step succeeded" 0 `got124'
do "`rec'" "`out'" H125 "a Python step whose Python is killed after writing its table stops the run with Failed and its name and no done-file after the same step succeeded" 0 `got125'
do "`rec'" "`out'" H126 "a second write to one exhibit through new_file() in Python stops the run with Failed and its name and its sentence and no done-file" 0 `got126'

* ---- Python not ready: one sentence before any folder is emptied ---------------------------------
* Each is a full run; markers in temp/, temp/explore/ and the three results folders must stay, and
* no done-file of the check is left.
local notready "Failed: Python is not ready for this project, for the reason just above."
* A clone whose packages are not installed (no .venv/), then the same clone without uv.lock.
local n 127
foreach case in lock venv {
    if "`case'" == "lock" erase "`N'/uv.lock"
    else copy "`P'/uv.lock" "`N'/uv.lock", replace
    quietly do "`here'/markers.do" "`N'" plant
    sleep 1100
    quietly cd "`N'/code"
    log using "`W'/h`n'.log", text name(h`n')
    capture noisily do master.do
    local rc = _rc
    log close h`n'
    quietly cd "`here'"
    global t_want = cond("`case'" == "lock", "This project has Python steps and no uv.lock: copy what is in code/templates/py-project/ into the project folder; then, once, in the project folder, type  uv sync --frozen  and run again.", "This clone's Python packages are not installed yet: once, in the project folder, type  uv sync --frozen  and run again.")
    quietly do "`here'/logsays.do" "`W'/h`n'.log"
    local ok = `said'
    global t_want "`notready'"
    quietly do "`here'/logsays.do" "`W'/h`n'.log"
    quietly do "`here'/markers.do" "`N'" check
    capture confirm file "`N'/temp/py_check.done"
    local got`n' = `rc' + 1000 * (!`ok' | !`said' | !`kept' | !_rc)
    local n = `n' + 1
}
do "`rec'" "`out'" H127 "a project with Python steps and no uv.lock stops the run with its sentence before anything is cleared" 601 `got127'
do "`rec'" "`out'" H128 "Python packages that are not installed (no .venv) stop the run with their sentence before anything is cleared" 601 `got128'
* In the project whose packages are installed: no .python-version, another Python version than it
* names, a package at another version than uv.lock names.
mata: f = st_local("P") + "/code/master.do"; s = cat(f); for (k = 1; k <= rows(s); k++) s[k] = substr(s[k], 1, 12) == "local steps " ? "local steps " + "analysis/01_pyflow.py" : s[k]; unlink(f); fh = fopen(f, "w"); for (k = 1; k <= rows(s); k++) fput(fh, s[k]); fclose(fh)
* The project's Python's version, as uv wrote it into .venv/pyvenv.cfg.
local have ""
capture mata: s = cat(st_local("P") + "/.venv/pyvenv.cfg"); s = select(s, ustrregexm(s, "^version_info *= *[0-9]")); st_local("have", rows(s) ? strtrim(substr(s[1], strpos(s[1], "=") + 1, .)) : "")
mata: v = tokens(st_local("have"), "."); st_local("other", cols(v) >= 3 ? v[1] + "." + strofreal(strtoreal(v[3]) + 1) : "3.99")
copy "`P'/.python-version" "`W'/python-version.keep", replace
copy "`P'/uv.lock" "`W'/uv.lock.keep", replace
local n 129
local cut 1
foreach case in noversion version package {
    if "`case'" == "noversion" erase "`P'/.python-version"
    if "`case'" == "version" mata: f = st_local("P") + "/.python-version"; if (fileexists(f)) unlink(f); fh = fopen(f, "w"); fput(fh, st_local("other")); fclose(fh)
    if "`case'" == "package" {
        copy "`W'/python-version.keep" "`P'/.python-version", replace
        mata: f = st_local("P") + "/uv.lock"; s = cat(f); i = selectindex(s :== "name = " + char(34) + "pandas" + char(34)); st_local("cut", strofreal(rows(i) == 1)); if (rows(i) == 1) s[i + 1] = "version = " + char(34) + "0.0.1" + char(34); unlink(f); fh = fopen(f, "w"); for (k = 1; k <= rows(s); k++) fput(fh, s[k]); fclose(fh)
    }
    quietly do "`here'/markers.do" "`P'" plant
    sleep 1100
    quietly cd "`C'"
    log using "`W'/h`n'.log", text name(h`n')
    capture noisily do master.do
    local rc = _rc
    log close h`n'
    quietly cd "`here'"
    if "`case'" == "noversion" global t_want "This project has Python steps and no .python-version that names Python's version, as in 3.14: in GitHub Desktop, discard the change that removed it, or copy it again from code/templates/py-project/"
    if "`case'" == "version" global t_want "This project needs Python `other' (.python-version); this is Python `have': once, in the project folder, type  uv sync --frozen  and run again."
    if "`case'" == "package" global t_want "Python packages that uv.lock names are not installed in this clone at the version it names (pandas 0.0.1 ("
    quietly do "`here'/logsays.do" "`W'/h`n'.log"
    local ok = `said'
    global t_want "`notready'"
    quietly do "`here'/logsays.do" "`W'/h`n'.log"
    quietly do "`here'/markers.do" "`P'" check
    capture confirm file "`P'/temp/py_check.done"
    local got`n' = `rc' + 1000 * (!`ok' | !`said' | !`kept' | !_rc | ("`case'" == "version" & "`have'" == "") | ("`case'" == "package" & !`cut'))
    local n = `n' + 1
}
copy "`W'/python-version.keep" "`P'/.python-version", replace
copy "`W'/uv.lock.keep" "`P'/uv.lock", replace
do "`rec'" "`out'" H129 "a project with Python steps and no .python-version stops the run with its sentence before anything is cleared" 601 `got129'
do "`rec'" "`out'" H130 "another Python version than .python-version names stops the run with its sentence before anything is cleared" 601 `got130'
do "`rec'" "`out'" H131 "a package at another version than uv.lock names stops the run with its sentence before anything is cleared" 601 `got131'
* The step run on its own by another Python than the project's, as an editor may: it stops with
* its sentence and writes nothing. That Python is the machine's python3, where there is one.
capture erase "`W'/ownpy.txt"
shell cd "`P'" && python3 code/analysis/02_pytab.py > "`W'/ownpy.txt" 2>&1
mata: s = fileexists(st_local("W") + "/ownpy.txt") ? cat(st_local("W") + "/ownpy.txt") : J(0, 1, ""); st_local("ok", strofreal(sum(strpos(s, "This is not the project's own Python (it is ") :== 1) == 1)); st_local("none", strofreal(rows(s) == 0 | any(ustrregexm(s, "(command )?not found|No such file"))))
if `none' {
    tempname fh
    file open `fh' using "`out'", write text append
    file write `fh' "TEST SKIP H132: this machine has no python3 besides the project's own" _n
    file close `fh'
}
else do "`rec'" "`out'" H132 "a Python step run on its own by another Python than the project's stops with its sentence" 1 `ok'
* A Python that quits with status 0 during the check (the toy project's code/_config.py replaced by
* a quit), with the done-file of an earlier check left in temp/: the run stops with the sentence
* before anything is cleared, and no done-file is left.
copy "`C'/_config.py" "`W'/_config.py.keep", replace
mata: f = st_local("C") + "/_config.py"; unlink(f); fh = fopen(f, "w"); fput(fh, "import sys"); fput(fh, "sys.exit(0)"); fclose(fh)
quietly do "`here'/markers.do" "`P'" plant
mata: fh = fopen(st_local("P") + "/temp/py_check.done", "w"); fput(fh, "ready"); fclose(fh)
sleep 1100
quietly cd "`C'"
log using "`W'/h133.log", text name(h133)
capture noisily do master.do
local rc = _rc
log close h133
quietly cd "`here'"
copy "`W'/_config.py.keep" "`C'/_config.py", replace
global t_want "`notready'"
quietly do "`here'/logsays.do" "`W'/h133.log"
quietly do "`here'/markers.do" "`P'" check
capture confirm file "`P'/temp/py_check.done"
local left = !_rc
capture erase "`P'/temp/py_check.done"
do "`rec'" "`out'" H133 "a Python that quits with status 0 during the check stops the run with the sentence before anything is cleared" 601 `=`rc' + 1000 * (!`said' | !`kept' | `left')'
* The done-file of an earlier check left in a temp/ made read-only, so that it cannot be erased: the
* run stops with the sentence that names it, before Python is called and before anything is
* cleared. chmod, which Windows lacks; a runner that erases a file in a read-only folder all the
* same cannot play the case either.
local why ""
mata: fh = fopen(st_local("P") + "/temp/sacrificial.txt", "w"); fput(fh, "x"); fclose(fh)
shell chmod a-w "`P'/temp"
capture erase "`P'/temp/sacrificial.txt"
local gone = !_rc
shell chmod u+w "`P'/temp"
capture erase "`P'/temp/sacrificial.txt"
if `gone' local why "this runner erases a file in a folder made read-only, as an administrator can"
if "`why'" != "" {
    tempname fh
    file open `fh' using "`out'", write text append
    file write `fh' "TEST SKIP H134: `why'" _n
    file close `fh'
}
else {
    quietly do "`here'/markers.do" "`P'" plant
    mata: fh = fopen(st_local("P") + "/temp/py_check.done", "w"); fput(fh, "ready"); fclose(fh)
    shell chmod a-w "`P'/temp"
    sleep 1100
    quietly cd "`C'"
    log using "`W'/h134.log", text name(h134)
    capture noisily do master.do
    local rc = _rc
    log close h134
    quietly cd "`here'"
    shell chmod u+w "`P'/temp"
    global t_want "Failed: the file `P'/temp/py_check.done, left by an earlier check of Python, cannot be deleted, so Python was not checked: delete that file, and run again (r(601))"
    quietly do "`here'/logsays.do" "`W'/h134.log"
    quietly do "`here'/markers.do" "`P'" check
    capture erase "`P'/temp/py_check.done"
    do "`rec'" "`out'" H134 "a done-file of an earlier check of Python that cannot be erased stops the run with the sentence that names it before anything is cleared" 601 `=`rc' + 1000 * (!`said' | !`kept')'
}

* ---- An empty key, a commented pin, the lineage chair_use() stamps --------------------------------
* chair_save refuses a text key with an empty value, as Stata's does, with the same sentence.
quietly do "`here'/pystep.do" "`P'" explore/05_pyblank.py blank
sleep 1100
quietly cd "`C'"
log using "`W'/h135.log", text name(h135)
capture noisily do master.do explore/05_pyblank.py
local rc = _rc
log close h135
quietly cd "`here'"
global t_want "chair_save: id does not identify a row of blank.dta: a value repeats or is missing"
quietly do "`here'/logsays.do" "`W'/h135.log"
mata: st_local("nofile", strofreal(!fileexists(st_local("P") + "/temp/explore/blank.dta")))
do "`rec'" "`out'" H135 "in Python chair_save refuses a text key with an empty value with the sentence for a missing key and saves nothing" 1 `=(`rc' != 0) & `said' & `nofile''
* A pin line inside a /* */ block of pins.do is no line for Python either; and what chair_use()
* loads carries the file inside the data root as its lineage, which to_pickle() keeps.
copy "`C'/pins.do" "`W'/pins.keep", replace
mata: fh = fopen(st_local("C") + "/pins.do", "a"); fput(fh, "/* an earlier pin, kept as a note:"); fput(fh, "global pin_toy " + char(34) + "v2" + char(34) + " /* inner */"); fput(fh, "*/"); fclose(fh)
quietly do "`here'/pystep.do" "`P'" explore/06_pystamp.py stamp
sleep 1100
quietly cd "`C'"
log using "`W'/h136.log", text name(h136)
capture noisily do master.do explore/06_pystamp.py
local rc = _rc
log close h136
quietly cd "`here'"
copy "`W'/pins.keep" "`C'/pins.do", replace
global t_want "chair_use: toy/toy v1"
quietly do "`here'/logsays.do" "`W'/h136.log"
do "`rec'" "`out'" H136 "a pin line inside a block comment of pins.do is no line for Python and the live line's version loads" 0 `=`rc' + 1000 * !`said''
global t_want "lineage: processed/toy/v1/toy.dta"
quietly do "`here'/logsays.do" "`W'/h136.log"
do "`rec'" "`out'" H137 "the lineage chair_use() puts on what it loads in Python is processed/<dataset>/<version>/<file>.dta with no path of the machine" 1 `said'
global t_want ""
