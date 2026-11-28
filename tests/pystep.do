* Writes a Python test step into the toy project: do pystep.do <project> <step path> <kind>
* The step begins with the lines of the project's code/templates/step.py as they ship, its import
* line included, up to the line that marks the template as not a step; the kind's lines follow.
* kinds: tab (writes the table <stem>.tex through new_file()), raise, quit, kill (tab, then Python
* raises an error, quits with status 0 or is killed), twice (tab, then a second write to the same
* table through new_file()), blank (chair_save on a text key with an empty value), stamp (prints
* the lineage chair_use() puts on what it loads)
args P s kind
local stem = substr("`s'", strrpos("`s'", "/") + 1, .)
local stem = substr("`stem'", 1, strlen("`stem'") - 3)
* "@" stands for a double quote, "~" for a backslash.
mata: b = J(0, 1, "")
if inlist("`kind'", "tab", "raise", "quit", "kill", "twice") mata: b = b \ "new_file(P.tables / @`stem'.tex@).write_text(@total 1~n@, encoding=@utf-8@)"
if "`kind'" == "raise" mata: b = b \ "raise RuntimeError(@a failure inside the Python script@)"
if "`kind'" == "quit" mata: b = b \ "sys.exit(0)"
if "`kind'" == "kill" mata: b = b \ "os.kill(os.getpid(), 9)"
if "`kind'" == "twice" mata: b = b \ "new_file(P.tables / @`stem'.tex@).write_text(@again@)"
if "`kind'" == "blank" mata: b = b \ "import pandas as pd" \ "chair_save(pd.DataFrame({@id@: [@a@, @@]}), P.temp / @explore@ / @blank.dta@, key=@id@)"
if "`kind'" == "stamp" mata: b = b \ "print(@lineage: @ + chair_use(@toy/toy@).attrs[@chair_lineage@][0])"
mata: t = cat(st_local("P") + "/code/templates/step.py"); m = selectindex(strpos(t, "raise SystemExit(" + char(34) + "templates/step.py is a template") :== 1); st_local("m", strofreal(rows(m) == 1 ? m[1] : 0))
if "`m'" == "0" {
    display as error "The line that marks code/templates/step.py as a template was not found: pystep.do takes the lines above it."
    exit 459
}
mata: s = t[1..m[1] - 1] \ subinstr(subinstr(b, "@", char(34)), "~", char(92)); f = st_local("P") + "/code/" + st_local("s"); if (fileexists(f)) unlink(f); fh = fopen(f, "w"); for (k = 1; k <= rows(s); k++) fput(fh, s[k]); fclose(fh)
