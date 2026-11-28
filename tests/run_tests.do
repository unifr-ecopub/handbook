/*
  The tests of project-template. Run them on the curator's machine, with the clones of handbook
  and project-template side by side in one folder: in Stata, cd into handbook/tests and type
      do run_tests.do
  They make toy projects from ../../project-template in tests/_t/. Each project has its data
  root inside its own folder, <project>/data/, holding one raw delivery and two toy versions
  (made once in _t/data/ and copied in). master.do takes a folder named data inside the project
  folder for the data root, as in a replication package, so the machine's own data-root file is
  not read. The Stata cases are in s_tests.do, the R cases in r_tests.do and the Python cases in
  py_tests.do; this file runs all three, and a stop inside one that no case catches is itself a
  TEST FAIL line. Each case writes TEST PASS, TEST FAIL or TEST SKIP. Besides tests/_t/, the run writes two files in tests/:
  results.txt, which holds every case, then the commit of project-template tested, and ends with the summary line, and Stata's batch log,
  run_tests.log. Git ignores all three. The R cases run on a toy project with R steps: they need
  R at the version the template's renv.lock names and, for their one restore, the network; where
  that R is not found each writes TEST SKIP and the Stata cases are the same. The restore copies
  the packages into the toy project, never links into renv's cache, so that no link lies under
  _t/. Outside the two repos the run writes only what R and renv write on any machine: renv's
  package cache and its sandbox (where RENV_PATHS_ROOT points, else renv's own folders in the
  home folder), uv's package cache, and the session folder in the system's temp folder that an R killed on purpose
  (H36) leaves behind. Nothing else.
  Two clones run at once are not tested here: one Stata cannot start two runs, so they stay with
  a shell script. A machine's data-root file is tested in a Stata of its own (s_tests.do).
*/
version 18
* Lines up to 255 characters stay on one line in a log; logsays.do joins the parts of a longer one.
set linesize 255
local here = subinstr(c(pwd), "\", "/", .)
local tmpl = substr("`here'", 1, strrpos(substr("`here'", 1, strrpos("`here'", "/") - 1), "/")) + "project-template"
mata: st_local("ok", strofreal(fileexists(st_local("here") + "/record.do")))
if "`ok'" != "1" {
    display as error "Failed: Stata is not in the tests folder of handbook. Type cd with that folder, then do run_tests.do."
    exit 170
}
local out "`here'/results.txt"
capture erase "`out'"
mata: st_local("ok", strofreal(fileexists(st_local("tmpl") + "/code/master.do")))
if "`ok'" != "1" {
    display as error "Failed: the folder project-template was not found beside handbook, at `tmpl'. The tests copy the template from there: clone project-template into the folder that holds handbook, then run the tests again."
    exit 601
}
global t_tests "`here'"
local rec "`here'/record.do"
* The toy projects' runs and the cases set Stata's PERSONAL folder: it is put back after the cases,
* whether they end or stop.
local pers "`c(sysdir_personal)'"

* ---- The Stata cases, in s_tests.do -------------------------------------------------------------
* A stop inside it that no case catches is itself a failure, so the run still reaches the R cases
* and its summary.
quietly cd "`here'"
capture noisily do "`here'/s_tests.do" "`here'"
local rc = _rc
forvalues i = 1/148 {
    capture log close `=cond(`i' < 10, "h0", "h")'`i'
}
capture log close h109b
capture log close h118b
capture log close master
quietly cd "`here'"
if `rc' do "`rec'" "`out'" S "the Stata cases in s_tests.do ran to their end" 0 `rc'

* ---- R steps: the cases in r_tests.do -----------------------------------------------------------
* A stop inside it that no case catches is itself a failure, so the run still reaches its summary.
quietly cd "`here'"
capture noisily do "`here'/r_tests.do" "`here'"
local rc = _rc
forvalues i = 30/122 {
    capture log close h`i'
}
capture log close h68b
capture log close rversion
capture log close master
quietly cd "`here'"
if `rc' do "`rec'" "`out'" R "the R cases in r_tests.do ran to their end" 0 `rc'

* ---- Python steps: the cases in py_tests.do ------------------------------------------------------
quietly cd "`here'"
capture noisily do "`here'/py_tests.do" "`here'"
local rc = _rc
capture log close h87
capture log close h103
forvalues i = 123/137 {
    capture log close h`i'
}
capture log close master
quietly cd "`here'"
if `rc' do "`rec'" "`out'" P "the Python cases in py_tests.do ran to their end" 0 `rc'
sysdir set PERSONAL "`pers'"

* ---- The commit of project-template tested ---------------------------------------------------------
* Its commit, and whether its files were as committed (git status lists nothing), from git; where
* git cannot be started from Stata (on Windows in batch mode), the line says so.
local tested "project-template tested: the commit is unknown (git could not be started from Stata)"
if !(c(os) == "Windows" & c(mode) == "batch") {
    capture erase "`here'/_t/commit.txt"
    capture erase "`here'/_t/status.txt"
    shell git -C "`tmpl'" rev-parse HEAD > "`here'/_t/commit.txt"
    shell git -C "`tmpl'" status --porcelain > "`here'/_t/status.txt"
    mata: c = fileexists(st_local("here") + "/_t/commit.txt") ? cat(st_local("here") + "/_t/commit.txt") : J(0, 1, ""); st_local("sha", rows(c) ? strtrim(c[1]) : "")
    mata: c = fileexists(st_local("here") + "/_t/status.txt") ? cat(st_local("here") + "/_t/status.txt") : J(0, 1, ""); st_local("nchanged", strofreal(rows(select(c, c :!= ""))))
    if ustrregexm("`sha'", "^[0-9a-f]{40}$") local tested = "project-template tested: commit `sha', " + cond(`nchanged' == 0, "its files as committed", "with `nchanged' file`=cond(`nchanged' > 1, "s", "")' changed or not committed (git status)")
}
tempname fh
file open `fh' using "`out'", write text append
file write `fh' "`tested'" _n
file close `fh'
display as text "`tested'"

* ---- Summary -------------------------------------------------------------------------------------
quietly cd "`here'"
mata: r = cat(st_local("out")); st_local("np", strofreal(sum(substr(r, 1, 9) :== "TEST PASS"))); st_local("nf", strofreal(sum(substr(r, 1, 9) :== "TEST FAIL"))); st_local("ns", strofreal(sum(substr(r, 1, 9) :== "TEST SKIP")))
local summary "template tests: `np' passed, `nf' failed, `ns' skipped (results.txt)"
tempname fh
file open `fh' using "`out'", write text append
file write `fh' "`summary'" _n
file close `fh'
display as text _n "`summary'"

