# 🐧 Linux, Tcl & Python for Chip Designers

[⬅️ Back to the Roadmap](../../README.md#stage-0) · [📋 All Cheat Sheets](README.md)

Chip engineers spend a large part of each day in a terminal, reading logs, running flows, and writing scripts. These are the commands you'll use most.

---

## 🐧 Linux Essentials

### 📂 Files & navigation

| Command | Does |
|:--|:--|
| `ls -ltrh` | List, newest last, human sizes |
| `cd -` | Jump back to the previous directory |
| `find . -name "*.sv"` | Find files by name |
| `du -sh * \| sort -h` | What's eating the disk? |
| `ln -s ../rtl rtl` | Symbolic link |
| `tar czf run.tgz run/` / `tar xzf run.tgz` | Pack / unpack |

### 🔍 Searching & slicing logs

```bash
grep -rn "VIOLATED" reports/                  # recursive, with line numbers
grep -c "Error" sim.log                       # count matches
grep -i -A3 -B1 "fatal" sim.log               # case-insensitive, with context
zgrep "slack" timing.rpt.gz                   # grep inside gzip files
tail -f run.log                               # follow a running log live
less +G run.log                               # open at the end (search with /)
awk '/^ *slack/ {print $NF}' timing.rpt | sort -n | head   # worst slacks (PrimeTime format: value is last)
awk '/[0-9] +slack \(/ {print $1}' timing.rpt | sort -n | head # worst slacks (OpenSTA format: value is first)
sed -i 's/clk_old/clk_new/g' *.sdc            # find & replace in place
diff -u old.rpt new.rpt                       # compare two reports
wc -l *.sv                                    # count lines of RTL
```

### ⚙️ Processes & jobs

```bash
nohup make sim > sim.log 2>&1 &   # run in the background, survive logout
jobs; fg %1                       # list / resume background jobs
htop                              # who's using the CPU and memory?
kill <pid>                        # ask a hung process to stop (SIGTERM)
kill -9 <pid>                     # force it (SIGKILL) only if that fails: no cleanup, no flushed logs
tmux new -s flow                  # persistent terminal session (detach: Ctrl-b d)
```

### 🔁 Bash loops you'll actually use

```bash
# Run a regression over several seeds
for seed in 1 2 3 42 1337; do
  ./simv +ntb_random_seed=$seed > log_$seed.txt
  grep -q "PASS" log_$seed.txt && echo "✅ $seed" || echo "❌ $seed"
done

# Pass/fail summary across all logs
grep -L "PASS" logs/*.log        # files that do NOT contain PASS
grep -l "UVM_ERROR :\s*[1-9]" logs/*.log   # UVM logs whose summary has a non-zero error count
```

---

## 📜 Tcl: The Language of EDA Tools

Every major EDA tool (Design Compiler, PrimeTime, Innovus, Vivado, OpenROAD) is driven by Tcl.

```tcl
# Variables & strings
set period 10.0
set half   [expr {$period / 2.0}]
puts "Half period: $half ns"

# Lists
set clocks {clk_core clk_io clk_mem}
foreach c $clocks { puts "Clock: $c" }
lappend clocks clk_dbg
llength $clocks                    ;# -> 4

# Conditionals & procs
proc slack_status {s} {
  if {$s < 0} { return "VIOLATED" } else { return "MET" }
}
puts [slack_status -0.12]

# Files
set fh [open "report.txt" w]
puts $fh "hello"
close $fh

# Dictionaries
set lib [dict create ss 0.72 tt 0.80 ff 0.88]
dict get $lib tt                   ;# -> 0.80
```

### 🧲 Tool-style collections

Synopsys tools (DC, PrimeTime) return *collections*, not Tcl lists, so plain `foreach` and `llength` don't work on them:

```tcl
# Synopsys style (Design Compiler, PrimeTime)
foreach_in_collection c [get_cells -hierarchical *reg*] {
  puts [get_object_name $c]
}
sizeof_collection [all_registers]
get_attribute [get_cells u_core] ref_name
report_timing -from [all_inputs] -max_paths 5 -nworst 1
```

```tcl
# OpenSTA / OpenROAD style: get_* returns a Tcl list of objects
foreach c [get_cells -hierarchical *reg*] {
  puts [get_full_name $c]
}
llength [all_registers]
get_property [get_cells u_core] ref_name
report_checks -path_delay min_max -group_path_count 5
```

> [!TIP]
> 🧠 **Tcl gotchas:** `{...}` means *no substitution*, `"..."` means *with substitution*, `[...]` means *run this command*. Always brace `expr` arguments: `expr {$a + $b}`.

---

## 🐍 Python for Hardware Engineers

### 📊 Parse a timing report

```python
import re
from pathlib import Path

# Matches both "slack (MET)  1.19" (PrimeTime) and "1.19  slack (MET)" (OpenSTA)
pat = re.compile(r"slack \((?:MET|VIOLATED)\)\s+(-?\d+\.\d+)"
                 r"|(-?\d+\.\d+)\s+slack \((?:MET|VIOLATED)\)")
text = Path("timing.rpt").read_text()
slacks = [float(m.group(1) or m.group(2)) for m in pat.finditer(text)]

if not slacks:
    raise SystemExit("no slack lines found: wrong file or report format?")
print(f"WNS = {min(slacks):.3f} ns, "
      f"TNS = {sum(s for s in slacks if s < 0):.3f} ns, "
      f"violators = {sum(s < 0 for s in slacks)}")
```

### 🔢 Generate test vectors / lookup tables

```python
import math
# 256-entry sine LUT as a $readmemh file
with open("sine.hex", "w") as f:
    for i in range(256):
        f.write(f"{int(127.5 + 127.5 * math.sin(2 * math.pi * i / 256)):02x}\n")
```

### 🧰 Useful libraries

| Library | For |
|:--|:--|
| [cocotb](https://www.cocotb.org/) | Writing testbenches in Python |
| `numpy`, `matplotlib` | Analysis & plotting (e.g., ADC FFTs, g<sub>m</sub>/I<sub>D</sub> curves) |
| `pandas` | Crunching regression and timing results |
| [gdstk](https://github.com/heitzmann/gdstk) / KLayout Python API | Reading/writing layout (GDS) |
| [pyuvm](https://github.com/pyuvm/pyuvm) | UVM in Python, on top of cocotb |

---

## 🌱 Git for Hardware Projects

```bash
git init && git add . && git commit -m "Initial RTL"
git switch -c fix-fifo-full          # new branch
git diff --stat                      # what changed?
git log --oneline --graph -15
git stash                            # park unfinished work
git stash pop                        # bring it back
```

**`.gitignore` for HDL projects:** `*.vcd`, `*.fst`, `*.vvp`, `sim_build/`, `runs/`, `*.log`, `obj_dir/`, `work/`, `csrc/`, `simv*`, `*.jou`. Commit sources, not generated files.

---

📚 **Go deeper:** [The Missing Semester (MIT)](https://missing.csail.mit.edu/) · [Tcl Tutorial](https://www.tcl-lang.org/man/tcl/tutorial/tcltutor.html)

<div align="center">

[⬅️ Back to the Roadmap](../../README.md#stage-0) · [📋 All Cheat Sheets](README.md)

</div>
