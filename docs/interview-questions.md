<div align="center">

# 🎯 VLSI Interview Question Bank

**Common interview questions, grouped by topic. Try each one yourself before opening the hint.** 🧠

[⬅️ Back to the Roadmap](../README.md)

</div>

---

> [!TIP]
> 💡 **How to use this:** Answer out loud or on paper, *then* open the hint. Hints give the key idea and, where it matters, the formula or a number to sanity-check against. They are not full answers. If a hint doesn't make sense to you, go back and study that topic properly.

## 📑 Sections
- [💡 Digital Logic](#digital)
- [⚛️ CMOS & Device Basics](#cmos)
- [💻 RTL Design](#rtl)
- [🧪 Verification (SV / UVM / SVA)](#dv)
- [⏱️ STA & Synthesis](#sta)
- [🏗️ Physical Design](#pd)
- [🧬 DFT](#dft)
- [🎛️ Analog](#analog)
- [🐧 Scripting & General](#general)
- [🗣️ Behavioral & Project Questions](#behavioral)

---

<a id="digital"></a>

## 💡 Digital Logic

<details><summary>1. Implement a 2:1 MUX using only NAND gates. How many do you need?</summary>

Four. One NAND (inputs tied) makes `~s`, then `y = NAND(NAND(a, ~s), NAND(b, s))`, which is `a·~s + b·s` by De Morgan.
</details>

<details><summary>2. Build an AND gate, an OR gate, and an inverter from 2:1 MUXes.</summary>

With `y = sel ? in1 : in0`: AND is `sel=a, in1=b, in0=0`. OR is `sel=a, in1=1, in0=b`. NOT is `sel=a, in1=0, in0=1`. Since you can build NOT and AND, the MUX is universal.
</details>

<details><summary>3. What's the difference between a latch and a flip-flop?</summary>

A latch is level-sensitive: transparent while enabled, so input changes pass straight through. A flip-flop is edge-triggered and samples only on the clock edge. A positive-edge flop is two latches back to back (master transparent-low, slave transparent-high).
</details>

<details><summary>4. Design a divide-by-3 clock divider with 50% duty cycle.</summary>

A mod-3 counter on `posedge` gives a signal `a` that is high for 1 of every 3 input cycles. Re-time `a` with a flop on `negedge` to get `b`, which is the same waveform shifted by half a cycle. `out = a | b` is high for 1.5 of 3 cycles: 50%. Mention that the negedge flop makes the duty cycle depend on the input clock's own duty cycle.
</details>

<details><summary>5. Design an FSM to detect the sequence "1011" (overlapping). Moore or Mealy, and why?</summary>

Mealy needs 4 states (S0, S1, S10, S101) and asserts the output in the same cycle as the last `1`. Moore needs 5 (an extra S1011 state) and asserts one cycle later. On overlap, after detecting `1011` the Mealy machine goes to S1 (the last `1` can start a new match). Moore outputs depend only on the state, so input glitches don't reach the output. Be ready to draw both.
</details>

<details><summary>6. What is metastability? How do you reduce its probability?</summary>

When setup/hold is violated, a flop's output can hang between 0 and 1 for an unbounded time before resolving. You can't prevent it, only make failures rare: a 2-flop (or 3-flop) synchronizer gives the first flop a full cycle to resolve.
`MTBF = e^(t_r / τ) / (T_w · f_clk · f_data)`, where `t_r` is the resolution time available, `τ` and `T_w` are flop constants. Because `t_r` is in the exponent, one extra flop stage multiplies MTBF enormously.
</details>

<details><summary>7. Convert a JK flip-flop to a D flip-flop (and D to T).</summary>

D from JK: drive `J = D`, `K = ~D` (then it only ever sets or resets). T from D: `D = T ^ Q` (toggle when `T = 1`, hold when `T = 0`).
</details>

<details><summary>8. Convert binary to Gray code and back. Why is Gray code used in counters that cross clock domains?</summary>

Binary → Gray: `g = b ^ (b >> 1)`. Gray → binary: `b[MSB] = g[MSB]`, then `b[i] = b[i+1] ^ g[i]` going down (a prefix XOR). Example: binary `0111` (7) → Gray `0100`, and 8 (`1000`) → `1100`: exactly one bit changes. A synchronizer sampling mid-change can only see the old or the new value, never a value that is off by a lot.
</details>

<details><summary>9. One-hot vs binary state encoding: trade-offs?</summary>

Binary uses `⌈log2 N⌉` flops but needs decode logic for next-state and outputs. One-hot uses `N` flops, each next-state equation is small and fast, and outputs are often a single flop. One-hot usually wins on FPGAs (flops are cheap) and for speed. Binary or Gray wins when flops or area matter. One-hot needs care for illegal states (more than one bit set), so add a safe default.
</details>

---

<a id="cmos"></a>

## ⚛️ CMOS & Device Basics

<p align="center"><img src="../assets/figures/cmos-inverter.svg" alt="CMOS inverter schematic with PMOS pull-up and NMOS pull-down, and its voltage transfer characteristic with the five operating regions, the switching threshold and the slope = -1 points" width="90%"/></p>
<p align="center"><sub><i>Figure: The CMOS inverter. PMOS pulls the output up, NMOS pulls it down, and the VTC is steepest at the switching threshold, where both devices are in saturation.</i></sub></p>

<details><summary>1. Draw the VTC of a CMOS inverter and mark the regions of operation of each transistor.</summary>

Five regions as V<sub>in</sub> rises: NMOS off / PMOS linear → NMOS sat / PMOS linear → both saturated (around V<sub>M</sub>, highest gain) → NMOS linear / PMOS sat → NMOS linear / PMOS off. V<sub>IL</sub> and V<sub>IH</sub> are the points where the slope is −1.
</details>

<details><summary>2. Why is the PMOS usually sized ~2–3× wider than the NMOS?</summary>

Hole mobility is roughly 2–3× lower than electron mobility in planar silicon, so a wider PMOS gives equal pull-up and pull-down strength: matched rise/fall times and V<sub>M</sub> ≈ V<sub>DD</sub>/2. In FinFET nodes strain engineering narrows the gap, so ratios closer to 1:1 to 1.5:1 are common. Note that the ratio for *minimum delay* is smaller than the ratio for *symmetric* switching.
</details>

<details><summary>3. What are the components of power dissipation in CMOS?</summary>

Dynamic `P = α · C · V² · f` (α = activity factor), short-circuit (both devices briefly on during slow input transitions), and leakage (subthreshold, gate, junction). Leakage dominates idle power at advanced nodes, which is why power gating and HVT cells exist. Lowering V is the strongest lever because of the square.
</details>

<details><summary>4. What is body effect? Velocity saturation? Channel-length modulation?</summary>

Body effect: V<sub>th</sub> rises as source-to-body voltage V<sub>SB</sub> increases (stacked NMOS in a NAND feel it). Velocity saturation: in short channels the carrier speed stops rising with the lateral field, so I<sub>D</sub> grows roughly linearly with V<sub>GS</sub> − V<sub>th</sub> instead of quadratically. CLM: the effective channel length shrinks as V<sub>DS</sub> rises, giving finite output resistance r<sub>o</sub> ≈ 1/(λ I<sub>D</sub>).
</details>

<details><summary>5. Why did the industry move from planar → FinFET → GAA?</summary>

Better electrostatic control as the gate wraps more sides of the channel (one → three → all four). This cuts short-channel effects, DIBL and leakage, so gate length and V<sub>DD</sub> can keep scaling. GAA nanosheets also let designers choose sheet width, while FinFET width comes only in whole fins.
</details>

<details><summary>6. What is latch-up and how is it prevented?</summary>

The parasitic PNP and NPN bipolar transistors formed by the wells and substrate make a PNPN thyristor. Once triggered (e.g., by an I/O overshoot) it shorts VDD to GND and stays on. It is prevented with guard rings, frequent well and substrate taps (tap cells in standard-cell rows), and spacing rules between NMOS and PMOS.
</details>

<details><summary>7. What are noise margins and how do you read them from the VTC?</summary>

`NM_L = V_IL − V_OL` and `NM_H = V_OH − V_IH`, where V<sub>IL</sub>/V<sub>IH</sub> are the unity-gain (slope −1) points. They tell you how much noise a logic level can tolerate before the next gate misreads it. A symmetric inverter (V<sub>M</sub> = V<sub>DD</sub>/2) balances the two margins.
</details>

<details><summary>8. Why are NAND gates preferred over NOR gates in CMOS?</summary>

A NAND has NMOS in series and PMOS in parallel. A NOR stacks the slow PMOS devices in series, so to match drive it needs very wide PMOS: more area, more input capacitance, and slower. That is why libraries and synthesis favor NAND-based logic.
</details>

---

<a id="rtl"></a>

## 💻 RTL Design

<details><summary>1. Blocking vs non-blocking assignments: when do you use each?</summary>

Non-blocking (`<=`) in clocked logic, blocking (`=`) in combinational logic. With `=` in a clocked block, `b = a; c = b;` makes `c` get the *new* `a` in simulation (one flop) while the intent was two flops, and the order of blocks starts to matter (races). See Cummings, *Nonblocking Assignments in Verilog Synthesis, Coding Styles That Kill!*
</details>

<details><summary>2. How can RTL accidentally infer a latch? How do you avoid it?</summary>

Any path through a combinational block that doesn't assign an output: an `if` without `else`, a `case` without `default`, or an output assigned in only some branches. Put defaults at the top of the block, cover all cases, and use `always_comb` so lint and synthesis warn you.
</details>

<p align="center"><img src="../assets/figures/async-fifo.svg" alt="Async FIFO block diagram: dual-port RAM between write and read clock domains, binary-to-Gray pointer logic, and two-flop synchronizers carrying each Gray pointer into the other domain" width="90%"/></p>
<p align="center"><sub><i>Figure: Async FIFO. Each side keeps its own pointer, and only the Gray-coded pointers cross the clock boundary, each through a 2-flop synchronizer.</i></sub></p>

<details><summary>3. Design an async FIFO. Why are the pointers Gray-coded?</summary>

Only one bit changes per increment, so a pointer sampled mid-change by the other domain's synchronizer reads as either the old or the new value, never a garbage mix. Pointers are `N+1` bits for a `2^N`-deep FIFO; the extra MSB tells full from empty.
- **Empty** (read domain): `rptr_gray == wptr_gray_synced`.
- **Full** (write domain): `wptr_gray == {~rptr_sync[N:N-1], rptr_sync[N-2:0]}` (top two bits inverted, the rest equal).

The synchronized pointers are 2–3 cycles stale, so full and empty assert early and deassert late. That is safe (pessimistic), never an overflow. Reference: Cummings, *Simulation and Synthesis Techniques for Asynchronous FIFO Design*.
</details>

<details><summary>4. Calculate the minimum FIFO depth: the writer sends 80 words in every 100 write cycles at f<sub>w</sub> = 100 MHz, one word per cycle within a burst. The reader takes 1 word every 2 cycles at f<sub>r</sub> = 160 MHz.</summary>

**Step 1, check the averages.** Write rate = 80/100 × 100 M = 80 Mwords/s. Read rate = 160 M / 2 = 80 Mwords/s. Read ≥ write on average, so a finite FIFO works. (If the reader were slower on average, no depth would be enough.)

**Step 2, find the worst burst.** "80 in 100" says nothing about where the 80 sit, so the worst case is 80 at the end of one window and 80 at the start of the next: **160 words back to back** in 160 write cycles = 1.6 µs.

**Step 3, subtract what is read meanwhile.**
`Depth = B − t_B × R_read = 160 − (1.6 µs × 80 M) = 160 − 128 = 32`

**Step 4, margins.** Add a few entries for the full flag's synchronizer latency (the writer sees the read pointer 2–3 read cycles late), then round up to a power of 2 if you use Gray pointers: 32 + margin → **64** for a safe design, or 32 if the interviewer says to ignore synchronizer delay. If the bursts are guaranteed isolated (one 80-word burst, 0.8 µs), the same formula gives 80 − 64 = 16.

State your assumptions out loud. That is most of what the interviewer is checking.
</details>

```mermaid
flowchart TD
    A{"What is crossing?"} --> B["Single-bit level<br/>(slow-changing enable, status)"]
    A --> C["Single-bit pulse"]
    A --> D["Multi-bit value"]
    B --> B1["2-flop synchronizer<br/>(3 flops at high frequency)"]
    C --> C1{"Source slower than destination,<br/>pulse ≥ 1.5 dest periods?"}
    C1 -- "Yes" --> B1
    C1 -- "No" --> C2["Toggle synchronizer + edge detect,<br/>or req/ack handshake"]
    D --> D1{"Counter that changes by ±1?"}
    D1 -- "Yes" --> D2["Gray code + 2-flop sync"]
    D1 -- "No" --> D3{"Streaming data?"}
    D3 -- "Yes" --> D4["Async FIFO"]
    D3 -- "No, occasional" --> D5["Hold data stable,<br/>sync a valid/req (MCP),<br/>ack back"]
    classDef q fill:#b45309,stroke:#fbbf24,color:#fff
    classDef ans fill:#15803d,stroke:#4ade80,color:#fff
    class A,C1,D1,D3 q
    class B1,C2,D2,D4,D5 ans
```

*Picking a CDC technique. Never synchronize the bits of a bus individually.*

<details><summary>5. How do you pass a single-bit pulse from a fast clock domain to a slow one?</summary>

A one-cycle pulse in the fast domain can fall between two slow edges and vanish. Convert it to a level by toggling a flop on each pulse, synchronize the toggle with 2 flops, then XOR the last two synchronizer stages to regenerate a one-cycle pulse in the slow domain. Pulses must be spaced at least ~2–3 destination cycles apart; if they can come faster, use a req/ack handshake or a FIFO.
</details>

<details><summary>6. How do you pass a multi-bit bus across clock domains?</summary>

Async FIFO for streams. For occasional values: hold the data stable, send a synchronized `req`/`valid`, sample the data in the destination when `req` arrives (it has been stable for 2+ cycles), and send `ack` back (MCP formulation). Gray code only works when the value changes by at most one step per source clock, like a pointer. **Never** synchronize each bit separately: the bits can resolve in different cycles and you capture a value that never existed.
</details>

<details><summary>7. Synchronous vs asynchronous reset: pros and cons?</summary>

Async: resets without a clock and keeps reset logic out of the data path, but the *deassertion* is asynchronous, so flops can go metastable or leave reset in different cycles. Use a reset synchronizer: **assert asynchronously, deassert synchronously.** Sync: fully timed by STA and filters glitches, but needs a running clock and adds a gate in front of every D pin.
</details>

<details><summary>8. What is clock gating, and why does a plain AND gate cause glitches?</summary>

Clock gating stops the clock to idle registers to save dynamic power (the clock net is often 30–40% of it). With `gclk = clk & en`, if `en` changes while `clk` is high (it usually does, since `en` comes from a posedge flop), the output gets a chopped, short pulse: a glitch that can clock flops. An ICG cell adds a latch that is transparent while `clk` is low, so `en` is frozen during the high phase: `gclk = clk & en_latched`. STA checks this as a clock-gating setup/hold check. Synthesis inserts ICGs automatically from `if (en) q <= d;` coding.
</details>

---

<a id="dv"></a>

## 🧪 Verification (SV / UVM / SVA)

<details><summary>1. What's the difference between `rand` and `randc`?</summary>

`randc` is random-cyclic: it goes through every possible value in a random order before repeating (a permutation). `rand` draws independently each time and can repeat. `randc` is costly for wide variables, so use it on small fields (e.g., a 4-bit ID).
</details>

<details><summary>2. Write a constraint for an array of 10 unique elements, each between 0 and 50.</summary>

```systemverilog
rand bit [5:0] a[10];
constraint c { foreach (a[i]) a[i] inside {[0:50]}; unique {a}; }
```
Without `unique` (older tools): `foreach (a[i]) foreach (a[j]) if (i < j) a[i] != a[j];`
</details>

<details><summary>3. Explain the UVM phases. Which ones are top-down vs bottom-up?</summary>

`build_phase` is top-down (a parent must create and configure children). All other function phases (`connect`, `end_of_elaboration`, `start_of_simulation`, `extract`, `check`, `report`, `final`) run bottom-up. The task phases consume time: `run_phase`, and in parallel with it the optional run-time phases `reset` → `configure` → `main` → `shutdown` (each with `pre_`/`post_`). See the [UVM cheat sheet](cheatsheets/uvm.md).
</details>

<details><summary>4. What is the UVM factory and why use it?</summary>

It creates objects by type through `type_id::create()` instead of `new()`, so a test can swap a class (`set_type_override` or `set_inst_override`) without touching the environment code. Example: replace the normal driver with an error-injecting driver in one test.
</details>

<details><summary>5. What's the difference between a sequence, a sequencer, and a driver?</summary>

The sequence generates transactions (an object, no hierarchy). The sequencer is a component that arbitrates between sequences and hands items over. The driver pulls items with `get_next_item()`, drives the pins through the virtual interface, then calls `item_done()`.
</details>

<details><summary>6. Code coverage vs functional coverage?</summary>

Code coverage (line, branch, toggle, FSM, expression) is automatic and measures which code ran. Functional coverage is written by you from the spec (covergroups, cover properties) and measures which features and scenarios happened. 100% code coverage with a missing feature in the RTL still passes, because the missing code can't be "uncovered". You need both.
</details>

<details><summary>7. Write an SVA: "once `req` goes high, `ack` must arrive within 1 to 3 cycles."</summary>

```systemverilog
a_req_ack: assert property (@(posedge clk) disable iff (!rst_n)
                            $rose(req) |-> ##[1:3] ack);
```
Add `c_req: cover property (@(posedge clk) $rose(req));` so you know it isn't passing vacuously.
</details>

<details><summary>8. `|->` vs `|=>`?</summary>

Overlapping `|->`: the consequent is checked starting in the same cycle the antecedent matched. Non-overlapping `|=>`: starting in the next cycle. `a |=> b` is the same as `a |-> ##1 b`.
</details>

<details><summary>9. What's a virtual interface and why is it needed?</summary>

An interface is a static instance created at elaboration, while classes are created at run time and can't contain one. A virtual interface is a handle (pointer) to a real interface instance, passed to the driver and monitor through `uvm_config_db`.
</details>

<details><summary>10. `fork...join` vs `join_any` vs `join_none`?</summary>

`join` waits for all child threads, `join_any` for the first one, `join_none` for none (the parent continues immediately). After `join_any`, the other threads keep running; use `disable fork` to kill them, e.g., for a timeout watchdog racing a wait.
</details>

<details><summary>11. Your UVM test ends at time 0 and nothing is driven. Why?</summary>

No objection was raised. `run_phase` ends as soon as no component holds an objection. Raise it in the test (or the top sequence) before starting stimulus, drop it after: `phase.raise_objection(this); seq.start(...); phase.drop_objection(this);`
</details>

---

<a id="sta"></a>

## ⏱️ STA & Synthesis

<details><summary>1. Write the setup and hold equations for a reg-to-reg path.</summary>

With skew = capture clock arrival − launch clock arrival:
- Setup: `t_cq + t_comb(max) + t_setup ≤ T + skew − t_uncertainty`
- Hold: `t_cq + t_comb(min) ≥ t_hold + skew + t_uncertainty`

Positive skew helps setup and hurts hold. Worked numbers are in the [STA cheat sheet](cheatsheets/sta-sdc.md).
</details>

<details><summary>2. Why can't you fix a hold violation by slowing down the clock?</summary>

Hold compares data launched by a clock edge against the capture flop sampling at that *same* edge: new data must not overwrite the old value too soon. Both sides are measured from the same edge, so `T` cancels out of the equation. Setup compares against the *next* edge, which is why it depends on `T`.
</details>

<details><summary>3. How do you fix setup violations? Hold violations? In what order?</summary>

Setup: upsize or swap to LVT, restructure logic, buffer long wires, useful skew, and if the gap is large, pipeline the RTL. Hold: add delay (buffers, delay cells, HVT/downsized cells) on the data path. Fix setup first, fix hold after CTS with propagated clocks in the fast corner, then re-check setup in the slow corner because hold buffers add delay.
</details>

<details><summary>4. What are false paths and multicycle paths? Give examples.</summary>

False path: a path that exists structurally but is never exercised or never needs timing, e.g., a test-mode mux path in functional mode, or a quasi-static config register written once at boot. (Asynchronous clock pairs are usually excluded with `set_clock_groups -asynchronous`.) Multicycle path: data is allowed N cycles, e.g., a result read only every other cycle with an enable. Use `-setup N` with `-hold N−1`.
</details>

<details><summary>5. You set `set_multicycle_path 2 -setup` and now see hundreds of hold violations. Why?</summary>

Moving the setup capture edge to `2T` also moves the default hold check to `T` (one edge before the setup edge). Data must now be stable a whole cycle after launch, which no real path satisfies. Add `set_multicycle_path 1 -hold` on the same path to move hold back to time 0.
</details>

<details><summary>6. What is OCV and why do we use derates?</summary>

Identical cells on the same die have different delays because of local process, voltage and temperature variation. STA models this pessimistically: for setup, the launch clock and data path are made slower (e.g., ×1.05 late derate) and the capture clock faster (×0.95 early derate); hold uses the opposite. AOCV makes the derate depend on path depth and distance (random variation averages out over long paths); POCV/LVF uses a per-cell sigma.
</details>

<details><summary>7. What is CPPR / CRPR?</summary>

Clock path pessimism removal. With derates, the clock buffers shared by launch and capture paths get a late value on one side and an early value on the other, which is physically impossible for one buffer at one instant. CPPR adds that difference back as credit. Without it, deep clock trees show fake violations.
</details>

<details><summary>8. What goes into an SDC file?</summary>

Clocks (`create_clock`, `create_generated_clock`, uncertainty, latency, transition), I/O constraints (`set_input_delay`, `set_output_delay`, `set_driving_cell`, `set_load`), exceptions (`set_false_path`, `set_multicycle_path`, `set_max_delay`, `set_clock_groups`), and design rules (`set_max_transition`, `set_max_fanout`, `set_max_capacitance`).
</details>

---

<a id="pd"></a>

## 🏗️ Physical Design

<details><summary>1. Walk through the PD flow from netlist to GDS.</summary>

Floorplan (die size, macros, I/O) → power plan → placement (with optimization) → CTS → routing → parasitic extraction → signoff (STA in all corners, DRC, LVS, IR/EM, antenna) → ECO loops → GDS.
</details>

<details><summary>2. What makes a good floorplan?</summary>

Macros near their I/O and the logic they talk to, pins on the edge facing the core, clear routing channels between macros, sensible aspect ratio and starting utilization (often 60–70%), and macro orientation chosen so pins face the logic.
</details>

<details><summary>3. What are the goals of CTS?</summary>

Deliver the clock to every sink with low skew and acceptable insertion delay, while meeting transition and capacitance limits and keeping clock power down. Modern flows aim for timing-driven (useful) skew rather than zero skew.
</details>

<details><summary>4. What causes congestion and how do you fix it?</summary>

High cell or pin density, cells with many pins in a small area, narrow channels between macros. Fix it with cell padding, partial placement blockages, lower utilization, better macro placement, or by fixing high-fanout or muxing-heavy logic in the RTL.
</details>

<details><summary>5. What is the antenna effect?</summary>

During fabrication, long metal connected only to a gate collects charge from plasma etching and can damage the thin gate oxide before the diffusion that would drain it is connected. Fix by layer hopping (break the wire and jump to a higher layer near the gate) or adding antenna diodes.
</details>

<details><summary>6. What is IR drop and electromigration?</summary>

IR drop: current through the resistive power grid lowers the local supply, which slows cells (static from average current, dynamic from simultaneous switching). EM: high current density gradually moves metal atoms, causing voids (opens) or hillocks (shorts) over the chip's lifetime. Both are fixed with wider or more straps, more vias, and spreading out high-activity cells.
</details>

<details><summary>7. DRC vs LVS?</summary>

DRC checks layout geometry against foundry rules (width, spacing, enclosure, density). LVS extracts devices and connectivity from the layout and compares them to the netlist or schematic. A layout can be DRC-clean and still fail LVS (e.g., a short between two nets).
</details>

---

<a id="dft"></a>

## 🧬 DFT

<details><summary>1. What is a stuck-at fault model?</summary>

Assumes a node is permanently stuck at 0 or 1. To detect stuck-at-0 on a node you must drive it to 1 (activate) and make the difference visible at an observable output (propagate). Simple, and it catches most manufacturing defects.
</details>

<details><summary>2. How does scan work?</summary>

Each flop gets a mux in front (scan flop) selected by `scan_enable`, and the flops are chained into shift registers. Shift a pattern in, pulse one functional capture clock, shift the response out (while shifting the next pattern in). Every flop becomes controllable and observable, so ATPG only has to handle the combinational logic between them.
</details>

<details><summary>3. Why do we need scan compression?</summary>

Test time is set by the longest chain. Compression feeds a few tester pins into a decompressor that drives hundreds of short internal chains, and compacts the outputs (e.g., a MISR or XOR tree). 50–100× less test data and time is typical.
</details>

<details><summary>4. What is MBIST?</summary>

Memory built-in self-test: an on-chip controller runs March algorithms (e.g., March C−) on embedded SRAMs and reports pass/fail. Often paired with repair: redundant rows/columns are swapped in using fuses.
</details>

<details><summary>5. What are transition faults, and launch-on-shift vs launch-on-capture?</summary>

A transition (delay) fault is a node that switches too slowly, caught by an at-speed test: launch a transition, capture one functional period later. Launch-on-shift (LOS): the last shift edge launches it, which needs an at-speed `scan_enable`. Launch-on-capture (LOC): two functional capture pulses, easier to implement, somewhat lower coverage.
</details>

<details><summary>6. Why do scan chains crossing clock domains need lockup latches?</summary>

During shift, two adjacent flops in different clock domains (or at different ends of a clock tree) see skew that can cause a hold violation: the data shifts through two flops on one edge. A lockup latch, transparent on the opposite phase, adds half a cycle of hold margin.
</details>

---

<a id="analog"></a>

## 🎛️ Analog

<details><summary>1. What are the conditions for a MOSFET to be in saturation?</summary>

NMOS: `V_GS > V_th` and `V_DS ≥ V_GS − V_th` (= V<sub>ov</sub>). Then `I_D ≈ ½ μC_ox (W/L) V_ov² (1 + λV_DS)`. In design you keep V<sub>DS</sub> a margin (~100 mV) above V<sub>ov</sub> across corners.
</details>

<details><summary>2. Derive the gain of a common-source amplifier with a resistive load.</summary>

Small-signal: the input sets `i_d = g_m v_in`, which flows into `R_D ∥ r_o`, so `A_v = −g_m (R_D ∥ r_o)`. With `g_m = 2I_D/V_ov`, the gain with an ideal current-source load is the intrinsic gain `g_m r_o`.
</details>

<details><summary>3. Why use a differential pair instead of a single-ended amplifier?</summary>

Common-mode rejection (supply and substrate noise appear on both sides and cancel), even-order distortion cancels, and the differential output swing is doubled. Cost: twice the devices and a need for common-mode feedback in fully differential designs.
</details>

<details><summary>4. What is phase margin and why do we target ~60°?</summary>

`PM = 180° + ∠L(jω)` at the frequency where the loop gain |L| = 1. Low PM means a closed-loop peak and ringing. For a two-pole loop, 45° gives about 23% step overshoot, 60° about 9% with fast settling, and ~76° is critically damped. 60° is a good balance of speed and ringing across corners.
</details>

<p align="center"><img src="../assets/figures/two-stage-opamp.svg" alt="Two-stage CMOS op-amp: differential input pair with current-mirror load, common-source second stage, and Miller compensation capacitor Cc with nulling resistor Rz between the stages" width="90%"/></p>
<p align="center"><sub><i>Figure: Two-stage op-amp with Miller compensation. The compensation capacitor across the second stage splits the poles, and the series nulling resistor handles the right-half-plane zero.</i></sub></p>

<details><summary>5. Why does Miller compensation work? What problem does it create?</summary>

C<sub>c</sub> across the second stage looks like `C_c (1 + A_2)` at the first stage's output, which creates a low-frequency dominant pole. The same feedback lowers the second stage's output impedance and pushes the output pole up: **pole splitting**.
- `GBW ≈ g_m1 / C_c`, output pole `p_2 ≈ g_m2 / C_L`
- For ~60° PM: `p_2 ≈ 2.2 × GBW`, i.e. `C_c ≳ 0.22 C_L` (with the zero ≥ 10× GBW)

The catch: C<sub>c</sub> also feeds the signal forward, creating a **right-half-plane zero** at `g_m2 / C_c` that adds gain but *subtracts* phase. Fix with a series nulling resistor: `R_z = 1/g_m2` cancels the zero, `R_z > 1/g_m2` moves it into the left half plane.
</details>

<details><summary>6. How does a bandgap reference achieve temperature independence?</summary>

V<sub>BE</sub> falls about −2 mV/°C (CTAT). The difference of two V<sub>BE</sub>s at different current densities, `ΔV_BE = V_T · ln(N)`, rises with temperature (PTAT, +0.087 mV/°C × ln N). Scale ΔV<sub>BE</sub> by a resistor ratio and add it to V<sub>BE</sub> so the slopes cancel. The output lands near 1.2 V, close to silicon's bandgap.
</details>

<details><summary>7. What is g<sub>m</sub>/I<sub>D</sub> and why is it useful?</summary>

Transconductance efficiency: how much g<sub>m</sub> you get per unit of current. High (~20–25 /V) in weak inversion: efficient but slow. Low (~5–8 /V) in strong inversion: fast but power-hungry. Pick g<sub>m</sub>/I<sub>D</sub> for the trade-off you want, then read current density, f<sub>T</sub> and intrinsic gain from simulated lookup tables. Sizing becomes systematic instead of trial and error.
</details>

<details><summary>8. What sets the stability of an LDO, and why is light load the hard case?</summary>

The loop has (at least) the error-amplifier pole and the output pole `1 / (2π (R_out ∥ R_L) C_out)`. The output resistance of the pass device rises as load current falls, so at light load the output pole moves to low frequency and fights the amplifier pole for dominance. Classic LDOs with a big external capacitor rely on its ESR zero to recover phase, which gives a valid ESR window. Capless LDOs make the internal node dominant and use Miller-type compensation. Always check PM across the full load range (0 to I<sub>max</sub>) and the full C<sub>out</sub>/ESR range.
</details>

<details><summary>9. What is kT/C noise? Give a number.</summary>

The sampled thermal noise of a resistor charging a capacitor, `v_n,rms = √(kT/C)`, independent of R. At 300 K: 1 pF gives about 64 µV rms, 100 fF about 200 µV. For a SAR ADC or switched-capacitor stage, the sampling capacitor size is set by this: each 6 dB (1 bit) of SNR costs 4× the capacitance. MOSFET channel noise is `4kTγ g_m` (current), and flicker noise falls as `1/(W L f)`, so low-1/f inputs use big devices.
</details>

---

<a id="general"></a>

## 🐧 Scripting & General

<details><summary>1. Grep a log for all lines with "VIOLATED" and count them.</summary>

`grep -c VIOLATED timing.rpt` counts matching *lines*. `grep -o VIOLATED timing.rpt | wc -l` counts every occurrence, even several on one line. Across files: `grep -c VIOLATED reports/*.rpt`.
</details>

<details><summary>2. Write a Python script to extract the worst negative slack from a timing report.</summary>

Regex on the slack lines, parse the float, take the minimum, and handle the empty case. Watch the report format: PrimeTime prints `slack (VIOLATED)  -0.42`, OpenSTA prints `-0.42  slack (VIOLATED)`. A version that handles both is in the [Linux, Tcl & Python cheat sheet](cheatsheets/linux-tcl-python.md).
</details>

<details><summary>3. In Tcl, loop over all cells matching `*reg*` and print their names.</summary>

PrimeTime/DC: `foreach_in_collection c [get_cells -hierarchical *reg*] { puts [get_object_name $c] }`. OpenSTA returns a plain Tcl list: `foreach c [get_cells -hierarchical *reg*] { puts [get_full_name $c] }`. Without `-hierarchical`, only the top level is searched.
</details>

---

<a id="behavioral"></a>

## 🗣️ Behavioral & Project Questions

- 📂 *Walk me through your best project. What was the hardest bug?*
- 🤔 *Why did you choose this architecture over the alternatives?*
- 📈 *How did you verify it? How do you know it's correct?*
- 🔁 *If you did it again, what would you change?*
- 🎯 *Why VLSI? Why this role (DV/PD/analog)?*
- 🤝 *Tell me about a time you disagreed with a teammate.*

> [!TIP]
> 🗣️ For project questions, have numbers ready: clock frequency, area or LUT count, number of tests and coverage, the slack you closed at. "It worked" is weak; "it closed at 250 MHz with 0.04 ns of setup slack after I pipelined the multiplier" is memorable.

---

<div align="center">

🙌 **Have a good question to add?** See [CONTRIBUTING.md](../CONTRIBUTING.md)!

[⬅️ Back to the Roadmap](../README.md)

</div>
