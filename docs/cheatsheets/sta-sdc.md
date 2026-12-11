# ⏱️ STA & SDC Cheat Sheet

[⬅️ Back to the Roadmap](../../README.md#stage-5) · [📋 All Cheat Sheets](README.md)

---

## 📐 The Two Equations You Must Know

For a path from launch flop **FF1** to capture flop **FF2**, both on the same clock:

```mermaid
flowchart LR
    CLK(["clk source"]) -- "t_L (launch latency)" --> FF1["FF1 (launch)"]
    CLK -- "t_C (capture latency)" --> FF2["FF2 (capture)"]
    FF1 -- "t_cq" --> LOGIC["combinational logic<br/>t_comb"]
    LOGIC -- "D pin" --> FF2
    classDef ff fill:#1d4ed8,stroke:#60a5fa,color:#fff
    classDef logic fill:#b45309,stroke:#fbbf24,color:#fff
    class FF1,FF2 ff
    class LOGIC logic
```

<p align="center"><img src="../../assets/figures/setup-hold-timing.svg" alt="Flip-flop timing diagram: D must be stable from the setup time before the capturing clock edge until the hold time after it, with an inset showing a setup violation that risks metastability" width="90%"/></p>
<p align="center"><sub><i>Figure: Setup is checked against the <b>next</b> capture edge; hold is checked against the <b>same</b> edge that launched the data.</i></sub></p>

| Check | Must hold | Slack |
|:--|:--|:--|
| ⏩ **Setup** (data not too slow) | `t_L + t_cq(max) + t_comb(max) ≤ T + t_C − t_setup − t_unc(setup)` | required − arrival ≥ 0 |
| ⏪ **Hold** (data not too fast) | `t_L + t_cq(min) + t_comb(min) ≥ t_C + t_hold + t_unc(hold)` | arrival − required ≥ 0 |

`t_L`, `t_C` = clock arrival at the launch / capture flop. **Skew** = `t_C − t_L` (positive when the capture clock is later).

Rewritten with skew: **setup** `t_cq + t_comb + t_setup ≤ T + skew − t_unc`, **hold** `t_cq + t_comb ≥ t_hold + skew + t_unc`.

> [!IMPORTANT]
> 🧠 **Positive skew helps setup and hurts hold** by exactly the same amount. `T` does not appear in the hold equation, so **slowing the clock never fixes hold.** A hold violation on silicon is a dead chip at every frequency; a setup violation just means a lower Fmax.

### 🧮 Worked example

Clock period `T = 1.0 ns` (1 GHz). `t_L = 0.30`, `t_C = 0.35`, `t_setup = 0.05`, `t_hold = 0.03`, setup uncertainty `0.05`, hold uncertainty `0.02` (all ns).

| | Arrival | Required | Slack |
|:--|:--|:--|:--|
| **Setup** (max delays: `t_cq = 0.08`, `t_comb = 0.62`) | 0.30 + 0.08 + 0.62 = **1.00** | 1.00 + 0.35 − 0.05 − 0.05 = **1.25** | 1.25 − 1.00 = **+0.25** ✅ |
| **Hold** (min delays: `t_cq = 0.07`, `t_comb = 0.10`) | 0.30 + 0.07 + 0.10 = **0.47** | 0.35 + 0.03 + 0.02 = **0.40** | 0.47 − 0.40 = **+0.07** ✅ |

Now let CTS push the capture clock later, `t_C = 0.50` (skew goes from +0.05 to +0.20). Setup slack grows to **+0.40**, hold slack drops to 0.47 − 0.55 = **−0.08** ❌. That is the trade-off in one line: the fix is ~0.08 ns of delay on the data path (a buffer or two), not a slower clock.

## 🔧 Fixing Violations

| ⏩ Setup violation | ⏪ Hold violation |
|:--|:--|
| Upsize driver cells / swap to low-Vt | Insert delay buffers / delay cells on the data path |
| Restructure logic, reduce depth, move late-arriving signals closer to the output | Downsize cells / swap to high-Vt on that path |
| Pipeline (add a register stage) | Reduce skew on that pair (or use skew in the other direction) |
| Useful skew (delay the capture clock, if the next stage has slack) | Fix *after* CTS, with propagated clocks and real skew |
| Better placement, shorter wires, buffer long nets | Check it isn't a missing exception (bad multicycle `-hold`) |
| Relax the clock (last resort, product decision) | ❌ Changing the period does nothing |

```mermaid
flowchart TD
    A["Violation in report_timing"] --> B{"Real path?<br/>(not a false / async / multicycle path)"}
    B -- "No" --> C["Fix the constraints:<br/>set_clock_groups, set_false_path,<br/>set_multicycle_path -setup N / -hold N-1"]
    B -- "Yes" --> D{"Setup or hold?"}
    D -- "Hold" --> E{"Clocks propagated?<br/>(post-CTS)"}
    E -- "No" --> F["Ignore for now:<br/>ideal-clock hold numbers are meaningless"]
    E -- "Yes" --> G["Add delay on the data path<br/>(buffers, HVT, downsize)<br/>check setup slack on the same path"]
    D -- "Setup" --> H{"How big?"}
    H -- "Small, under ~10% of T" --> I["Upsize / LVT swap,<br/>buffer long nets, useful skew"]
    H -- "Large" --> J["Change the RTL:<br/>pipeline, retime, restructure"]
    classDef bad fill:#be185d,stroke:#f472b6,color:#fff
    classDef good fill:#15803d,stroke:#4ade80,color:#fff
    class A bad
    class C,G,I,J good
```

> [!TIP]
> 🔁 **Fix order:** setup first (it drives cell sizing and placement), hold last (after CTS, in the hold corner), then re-check setup, because hold buffers add delay to paths that may be setup-critical in the slow corner.

## 📝 SDC Command Reference

```tcl
# --- Clocks ---------------------------------------------------------------
create_clock -name clk   -period 10.0 [get_ports clk]               ;# 100 MHz
create_clock -name clk_b -period 8.0  [get_ports clk_b]             ;# 125 MHz, unrelated source
create_clock -name vclk  -period 10.0                               ;# virtual clock (no source pin) for I/O
create_generated_clock -name clk_div2 -source [get_ports clk] \
    -divide_by 2 [get_pins u_div/q_reg/Q]
set_clock_groups -asynchronous -group {clk clk_div2} -group {clk_b} ;# no timing between groups

# --- Clock quality --------------------------------------------------------
set_clock_uncertainty -setup 0.20 [get_clocks clk]                  ;# jitter + margin
set_clock_uncertainty -hold  0.05 [get_clocks clk]
set_clock_latency -source 0.5 [get_clocks clk]                      ;# off-chip source latency
set_clock_transition 0.15 [get_clocks clk]                          ;# ideal-clock slew (pre-CTS)
set_propagated_clock [all_clocks]                                   ;# post-CTS: use real clock tree

# --- I/O ------------------------------------------------------------------
set_input_delay  3.0 -clock vclk [get_ports {din[*] valid}]         ;# external logic uses 3 ns of the cycle
set_output_delay 2.0 -clock vclk [all_outputs]                      ;# external logic needs 2 ns
set_driving_cell -lib_cell BUFX2 [get_ports {din[*] valid}]         ;# data inputs, not the clock port
set_load 0.05 [all_outputs]

# --- Exceptions -----------------------------------------------------------
set_false_path -from [get_ports rst_n]                              ;# only if reset is synchronized inside
set_multicycle_path 2 -setup -from [get_cells cfg_reg*] -to [get_cells dp_reg*]
set_multicycle_path 1 -hold  -from [get_cells cfg_reg*] -to [get_cells dp_reg*]
set_max_delay 5.0 -from [get_pins a_reg/Q] -to [get_pins b_reg/D]   ;# e.g. bound a CDC path

# --- Design rules ---------------------------------------------------------
set_max_transition 0.5 [current_design]
set_max_fanout 16 [current_design]
```

> [!TIP]
> 🔁 **Multicycle rule:** `-setup N` moves the capture edge from `T` to `N·T`. The hold check follows it to `(N−1)·T`, which is far too strict, so add `-hold N−1` to pull hold back to the launch edge (time 0). Forgetting the `-hold` line creates thousands of fake hold violations, and the "fix" is a sea of buffers.

> [!WARNING]
> ⚠️ `set_false_path` and `set_clock_groups -asynchronous` remove *all* timing, including max delay. On real CDC paths (Gray pointers, mux-recirculation data) many teams use `set_max_delay -datapath_only` instead so the bus skew stays bounded.

## 📊 Reading a Timing Report

PrimeTime-style setup report (OpenSTA prints the same columns, with the slack value before the word `slack`):

```
Startpoint: u_a/q_reg (rising edge-triggered flip-flop clocked by clk)
Endpoint:   u_b/d_reg (rising edge-triggered flip-flop clocked by clk)
Path Type: max                              ◄── max = setup, min = hold

  Point                          Incr      Path
  clock clk (rise edge)          0.00      0.00
  clock network delay            0.45      0.45     ◄── launch clock latency (t_L)
  u_a/q_reg/CK -> Q              0.32      0.77     ◄── t_cq
  u_add/U12/Y                    1.10      1.87     ◄── combinational delays
  ...
  u_b/d_reg/D                              8.94     ◄── DATA ARRIVAL
  clock clk (rise edge)         10.00     10.00     ◄── next edge (T)
  clock network delay            0.50     10.50     ◄── capture clock latency (t_C)
  clock uncertainty             -0.25     10.25
  library setup time            -0.12     10.13     ◄── DATA REQUIRED
  -------------------------------------------------
  slack (MET)                               1.19     ◄── required − arrival
```

What to look at first: **startpoint/endpoint clocks** (same clock? a CDC path that should be excluded?), **one huge `Incr`** (a long wire or weak driver: look for a high transition), and **clock network delays** (big launch/capture difference = skew problem, not a logic problem).

## 🌡️ Corners & Variation

| Term | Meaning |
|:--|:--|
| **PVT** | Process (SS/TT/FF), Voltage, Temperature |
| **Setup corner** | Usually SS, low voltage. Temperature inversion at advanced nodes can make *cold* slower than hot, so check both |
| **Hold corner** | Usually FF, high voltage. Also check hold at SS: clock skew can be worse there |
| **OCV / AOCV / POCV** | On-chip variation models: flat derate / depth- and distance-aware tables / statistical (sigma per cell) |
| **Derate** | e.g. setup: launch path × 1.05 (late), capture clock path × 0.95 (early), which is pessimistic on purpose |
| **CPPR / CRPR** | Removes the derate pessimism on the clock path shared by launch and capture (one buffer can't be fast and slow at once) |
| **MMMC** | Multi-mode multi-corner: analyze all modes (functional, scan, ...) × all corners together |
| **SI / crosstalk** | Aggressor switching opposite to the victim slows it (setup risk); same direction speeds it up (hold risk) |

## 🗂️ Key Files

| File | Contains |
|:--|:--|
| `.lib` (Liberty) | Cell timing/power tables (one file per corner) |
| `.sdc` | Constraints (this page) |
| `.v` netlist | Gates and connections |
| `.spef` | Extracted wire R/C parasitics |
| `.sdf` | Delays for back-annotated gate-level simulation |

---

📚 **Go deeper:** Bhasker & Chadha's *Static Timing Analysis for Nanometer Designs* · try it on [examples/05-asic-flow](../../examples/05-asic-flow/)

<div align="center">

[⬅️ Back to the Roadmap](../../README.md#stage-5) · [📋 All Cheat Sheets](README.md)

</div>
