<div align="center">

<img src="assets/banner.svg" alt="The Ultimate VLSI Roadmap: from transistor to tape-out" width="100%"/>

### From *"What is a transistor?"* to *"I taped out a chip."* 🔬➡️💾

**A free, structured, and current guide to becoming a chip designer, written with freshers and enthusiasts in Bangladesh in mind 🇧🇩**

[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen?style=for-the-badge&logo=github)](CONTRIBUTING.md)
[![Updated](https://img.shields.io/badge/Updated-Dec%202026-blue?style=for-the-badge&logo=googlecalendar&logoColor=white)](#trends)
[![Made in Bangladesh](https://img.shields.io/badge/Made%20in-Bangladesh-006a4e?style=for-the-badge)](#bangladesh)
[![Open Source Silicon](https://img.shields.io/badge/Open%20Source-Silicon-orange?style=for-the-badge&logo=opensourceinitiative&logoColor=white)](#toolbox)
[![License: CC BY 4.0 + MIT](https://img.shields.io/badge/License-CC%20BY%204.0%20%2B%20MIT-lightgrey?style=for-the-badge)](LICENSE)

[![Verilog](https://img.shields.io/badge/Verilog-HDL-informational?style=flat-square)](#stage-3)
[![SystemVerilog](https://img.shields.io/badge/SystemVerilog-UVM-informational?style=flat-square)](#stage-4)
[![Python](https://img.shields.io/badge/Python-cocotb-3776AB?style=flat-square&logo=python&logoColor=white)](#stage-4)
[![Tcl](https://img.shields.io/badge/Tcl-EDA%20Scripting-lightgrey?style=flat-square)](#stage-0)
[![RISC-V](https://img.shields.io/badge/RISC--V-Open%20ISA-283272?style=flat-square&logo=riscv&logoColor=white)](#projects)

<br/>

**[🗺️ Roadmap](#roadmap) • [🧭 Tracks](#tracks) • [📅 12-Month Plan](#plan) • [🧪 Examples](examples/) • [📋 Cheat Sheets](docs/cheatsheets/) • [🛠️ Toolbox](#toolbox) • [🎯 Interviews](#interviews)**

</div>

---

## 📖 Table of Contents

<details open>
<summary><b>Click to expand / collapse</b></summary>

- [👋 Why VLSI, Why Now?](#why-vlsi)
- [📂 What's in This Repo](#repo-map)
- [🏭 How a Chip Gets Made](#chip-flow)
- [🗺️ The Roadmap at a Glance](#roadmap)
- [🧭 Pick Your Career Track](#tracks)
- [📅 A 12-Month Study Plan](#plan)
- **📚 The Stages**
  - [🧰 Stage 0: Foundations & Toolkit](#stage-0)
  - [💡 Stage 1: Digital Logic & Computer Architecture](#stage-1)
  - [⚛️ Stage 2: CMOS & VLSI Fundamentals](#stage-2)
  - [💻 Stage 3: RTL Design with Verilog / SystemVerilog](#stage-3)
  - [🧪 Stage 4: Functional Verification](#stage-4)
  - [⏱️ Stage 5: Synthesis, STA & DFT](#stage-5)
  - [🏗️ Stage 6: Physical Design](#stage-6)
  - [🎛️ Stage 7: Analog & Mixed-Signal Design](#stage-7)
  - [🔌 Stage 8: FPGA Prototyping](#stage-8)
- [🛠️ The Open-Source Silicon Toolbox](#toolbox)
- [🪜 Project Ladder](#projects)
- [🔥 What's Hot in 2026](#trends)
- [🎯 Acing Your VLSI Interview](#interviews)
- [🇧🇩 VLSI in Bangladesh](#bangladesh)
- [🌐 Communities & Staying Current](#communities)
- [🤝 Contributing](#contributing)

**📎 Companion guides:** [🐧 Setup](docs/setup-guide.md) · [🧪 Examples](examples/) · [📋 Cheat Sheets](docs/cheatsheets/) · [🧭 Specializations](docs/specializations.md) · [💼 Career](docs/career-guide.md) · [📚 Bookshelf](docs/bookshelf.md) · [🎯 Interview Q&A](docs/interview-questions.md) · [🔤 Glossary](docs/glossary.md)

</details>

---

<a id="why-vlsi"></a>

## 👋 Why VLSI, Why Now?

Every phone, car, satellite, and data center runs on chips, and there still aren't enough people who know how to design them. 🌍

> [!NOTE]
> 🇧🇩 Bangladesh already has **700+ chip designers**, and the government has set a target of **USD 1 billion in semiconductor export earnings by 2030** ([Invest Bangladesh](https://investbangladesh.gov.bd/investment-sector/semiconductor)). Local design houses hire for verification, physical design, DFT, and analog roles, and the skills in this guide are the ones their interviews test.

**How to use this guide:**

1. 🧭 **Pick a track** that interests you. You can switch later; most people do at least once.
2. 🧱 **Work through the stages in order.** Stages 0–3 are for everyone, whatever track you choose.
3. ✅ **Be honest with the checkpoints.** If you can't do an item without looking it up, you're not done with that stage.
4. 🛠️ **Build the projects.** A GitHub repo full of working designs says more about you than any certificate.
5. 🔁 **Come back now and then.** The guide is revised as the industry changes.

> [!TIP]
> 💡 **Learn by doing.** For every hour of video, spend at least two hours writing RTL, running simulations, or drawing schematics. Everything you need is free; see the [🛠️ Toolbox](#toolbox).

---

<a id="repo-map"></a>

## 📂 What's in This Repo

This README is the **map**. The rest of the repo holds the detail and the hands-on code:

| | Guide | What you'll find |
|:--:|:--|:--|
| 🐧 | **[Setup Guide](docs/setup-guide.md)** | A free chip-design lab on Linux, Windows (WSL), or macOS in about 30 minutes |
| 🧪 | **[Hands-On Examples](examples/)** | Runnable RTL and testbenches: counter, UART, FIFOs, a formal proof, cocotb, and a full RTL → GDS flow |
| 📋 | **[Cheat Sheets](docs/cheatsheets/)** | SystemVerilog · UVM · STA & SDC · Linux/Tcl/Python |
| 🧭 | **[Specializations](docs/specializations.md)** | Other areas: RF, memory, SerDes, PMIC, packaging, process/TCAD, validation, EDA, accelerator hardware, security, photonics |
| 💼 | **[Career Guide](docs/career-guide.md)** | Portfolio, résumé, job search, interviews, MS/PhD, your first 90 days |
| 📚 | **[Bookshelf](docs/bookshelf.md)** | The standard textbooks, by topic and level |
| 🎯 | **[Interview Question Bank](docs/interview-questions.md)** | ~70 questions with hints, grouped by topic |
| 🔤 | **[Glossary](docs/glossary.md)** | The common acronyms, explained in plain words |

<details>
<summary><b>🌳 Repository tree</b></summary>

```text
Ultimate-VLSI-Roadmap/
├── README.md                  ← you are here: the roadmap
├── CONTRIBUTING.md
├── LICENSE                  ← CC BY 4.0 (guides) + MIT (code)
├── assets/
│   ├── banner.svg
│   └── figures/               ← diagrams used across the guides
├── docs/
│   ├── setup-guide.md
│   ├── specializations.md
│   ├── career-guide.md
│   ├── bookshelf.md
│   ├── interview-questions.md
│   ├── glossary.md
│   └── cheatsheets/
│       ├── README.md
│       ├── systemverilog.md
│       ├── uvm.md
│       ├── sta-sdc.md
│       └── linux-tcl-python.md
├── examples/
│   ├── README.md              ← how to run them, what each one teaches
│   ├── 01-counter/            ← always_ff, self-checking testbench
│   ├── 02-uart/               ← FSMs, synchronizer, loopback test
│   ├── 03-sync-fifo/          ← random test + formal proof + cocotb
│   ├── 04-async-fifo/         ← clock domain crossing, Gray code
│   ├── 05-asic-flow/          ← SDC + LibreLane: RTL → GDSII
│   └── Makefile               ← make sim | lint | formal | synth | cocotb
└── .github/                   ← issue templates and repo automation
```

</details>

---

<a id="chip-flow"></a>

## 🏭 How a Chip Gets Made

Before you pick a track, it helps to see the whole assembly line. A chip starts as a written specification, becomes RTL, gets verified, synthesized into gates, laid out as geometry, and is finally handed to the foundry as a GDSII file (the "tape-out"). After fabrication, every die is tested before it ships. Each box below is a job title somewhere, and each one maps to a stage in this roadmap.

<p align="center"><img src="assets/figures/vlsi-design-flow.svg" alt="End-to-end VLSI design flow in ten steps: specification, architecture, RTL design, verification, synthesis and DFT, physical design, signoff, tape-out, fabrication, and packaging and test" width="90%"/></p>
<p align="center"><sub><i>Figure: The end-to-end chip flow, from specification to tape-out and test.</i></sub></p>

---

<a id="roadmap"></a>

## 🗺️ The Roadmap at a Glance

```mermaid
flowchart TD
    A["🧰 Stage 0<br/>Foundations & Toolkit<br/><i>Math · Circuits · Linux · Python · Git</i>"] --> B["💡 Stage 1<br/>Digital Logic &<br/>Computer Architecture"]
    A --> C["⚛️ Stage 2<br/>CMOS & VLSI<br/>Fundamentals"]
    B --> D["💻 Stage 3<br/>RTL Design<br/>Verilog / SystemVerilog"]
    C --> D
    C --> H["🎛️ Stage 7<br/>Analog & Mixed-Signal"]

    D --> E["🧪 Stage 4<br/>Verification<br/>SV · UVM · cocotb · Formal"]
    D --> F["⏱️ Stage 5<br/>Synthesis · STA · DFT"]
    D --> I["🔌 Stage 8<br/>FPGA Prototyping"]
    F --> G["🏗️ Stage 6<br/>Physical Design<br/>RTL → GDSII"]
    H --> J
    E --> J["🎯 Interview Prep<br/>& Portfolio"]
    G --> J
    I --> J
    J --> K(["🏆 Tape out your own chip<br/>& land the job"])

    classDef base fill:#1e293b,stroke:#64748b,color:#f8fafc
    classDef front fill:#1d4ed8,stroke:#60a5fa,color:#fff
    classDef back fill:#6d28d9,stroke:#a78bfa,color:#fff
    classDef analog fill:#b45309,stroke:#fbbf24,color:#fff
    classDef goal fill:#15803d,stroke:#4ade80,color:#fff
    class A,B,C base
    class D,E,I front
    class F,G back
    class H analog
    class J,K goal
```

<div align="center">

🟦 **Front-end** (design / verification / FPGA) &nbsp;•&nbsp; 🟪 **Back-end** (implementation) &nbsp;•&nbsp; 🟧 **Analog / Custom** &nbsp;•&nbsp; 🟩 **Goal**

</div>

---

<a id="tracks"></a>

## 🧭 Pick Your Career Track

There's no single "VLSI job". The industry splits into a handful of specialist roles, and teams are built from all of them:

```mermaid
mindmap
  root((Chip design careers))
    Front-end
      RTL Design
      Design Verification
      FPGA Engineering
    Implementation
      Synthesis and STA
      DFT
      Physical Design
    Analog and Custom
      Analog and Mixed-Signal
      Custom Layout
    Infrastructure
      CAD and EDA
      Post-silicon Validation
```

Here is what each role does day to day, and which stages matter most for it:

| Track | What you actually do | Core skills | Key stages | Typical tools |
|:--|:--|:--|:--:|:--|
| 💻 **RTL Design** | Turn specs into synthesizable hardware | Verilog/SV, micro-architecture, CDC, low-power | 1 · 3 · 5 | VCS, Xcelium, Spyglass, Verilator |
| 🧪 **Design Verification (DV)** | Prove the design is correct, or break it trying | SystemVerilog, UVM, SVA, coverage, Python | 3 · 4 | VCS, Questa, Xcelium, cocotb, JasperGold |
| 🧬 **DFT** | Make chips testable after manufacturing | Scan, ATPG, MBIST, JTAG, fault models | 3 · 5 | Tessent, TestMAX, Modus |
| ⏱️ **STA / Synthesis** | Make sure the chip meets its clock frequency | Timing constraints (SDC), timing closure | 2 · 5 | PrimeTime, Tempus, Design Compiler, Genus |
| 🏗️ **Physical Design (PD)** | Turn a netlist into real geometry (GDSII) | Floorplan, placement, CTS, routing, signoff | 2 · 5 · 6 | Innovus, Fusion Compiler, Calibre, OpenROAD |
| 🎛️ **Analog / Mixed-Signal** | Design amplifiers, data converters, PLLs, regulators | Device physics, small-signal, noise, feedback | 2 · 7 | Virtuoso, Spectre, Xschem, ngspice |
| 📐 **Analog / Custom Layout** | Draw transistor-level layout that matches and survives | Matching, DRC/LVS, parasitics, EM/IR | 2 · 7 | Virtuoso Layout, Calibre, Magic, KLayout |
| 🔌 **FPGA Engineer** | Build and prototype systems on reconfigurable logic | RTL, timing, IP integration, embedded | 1 · 3 · 8 | Vivado, Quartus, Yosys + nextpnr |
| ⚙️ **CAD / EDA Engineer** | Build the flows and scripts every other engineer relies on | Python, Tcl, Linux, algorithms | 0 · 5 · 6 | Everything, plus a lot of scripting |

> [!TIP]
> 🎯 **Not sure?** In Bangladesh most entry-level openings are in **DV** and **PD**. Do Stages 0–4, try a little of everything, then specialize. In my experience, the engineers who grow fastest are the ones who understand at least one stage on either side of their own.

🧭 **More paths:** RF, memory, SerDes, packaging, process/TCAD, post-silicon validation, EDA development, accelerator hardware, and more in **[Specializations](docs/specializations.md)**.

---

<a id="plan"></a>

## 📅 A 12-Month Study Plan

This plan assumes 10–15 hours a week alongside university or a job. Speed up or slow down as you need to; what matters is actually finishing each stage, not the calendar.

```mermaid
timeline
    title Twelve months from basics to job-ready
    section Foundations
        Month 1 : Linux, Git, Python, Tcl
        Month 2 : Digital logic and FSMs
        Month 3 : Computer architecture : MOSFET basics
        Month 4 : CMOS inverter, delay, power
    section Front-end
        Month 5 : Verilog and SystemVerilog RTL
        Month 6 : CDC, async FIFO, pipelines
        Month 7 : SV OOP, constrained random, coverage
        Month 8 : UVM or cocotb, SVA and formal
    section Back-end and launch
        Month 9 : Synthesis, SDC, STA, DFT basics
        Month 10 : RTL to GDS with LibreLane
        Month 11 : Specialize in PD or analog
        Month 12 : Portfolio, mock interviews, applications
```

| Month | Focus | Milestone 🏁 |
|:--:|:--|:--|
| **1** | 🧰 Linux, Git, Python, Tcl basics · circuit theory refresh | Your dotfiles and first scripts on GitHub |
| **2** | 💡 Digital logic, FSMs, number systems | 50+ [HDLBits](https://hdlbits.01xz.net/) problems solved |
| **3** | 💡 Computer architecture · ⚛️ MOSFET basics | Hand-draw a 5-stage RISC-V pipeline |
| **4** | ⚛️ CMOS inverter, delay, power, layout basics | Simulate an inverter in ngspice and measure t<sub>pd</sub> |
| **5** | 💻 Verilog/SV RTL, coding guidelines | UART TX/RX + FIFO, lint-clean in Verilator |
| **6** | 💻 Advanced RTL: CDC, async FIFO, pipelines | An async FIFO that survives a randomized testbench |
| **7** | 🧪 SystemVerilog OOP, constrained random, coverage | A class-based testbench with functional coverage |
| **8** | 🧪 UVM **or** cocotb, plus SVA / formal | A UVM (or cocotb) environment for your UART or FIFO |
| **9** | ⏱️ Synthesis, SDC, STA concepts, DFT basics | Synthesize with Yosys and read the timing reports |
| **10** | 🏗️ Physical design flow (RTL → GDS) | Run LibreLane or ORFS end to end on your own design |
| **11** | 🏗️ **or** 🎛️ Specialize: PD in depth, or analog | Clean DRC/LVS on a small block **or** a working OTA |
| **12** | 🎯 Portfolio, mock interviews, applications | A polished GitHub and résumé, and applications sent |

---

<a id="stage-0"></a>

## 🧰 Stage 0: Foundations & Toolkit

> **🎯 Goal:** Get comfortable with the math, circuits, and command-line tools that chip engineers use every day.

<table>
<tr>
<td width="50%" valign="top">

### 📚 Topics
- ➗ Linear algebra, calculus, basic probability
- 🔌 Circuit theory: KVL/KCL, Thevenin, RC/RLC transients, Laplace
- 🔋 Semiconductor basics: PN junction, diode, BJT, MOSFET
- 🐧 **Linux**: shell, file system, `grep`/`sed`/`awk`, `vim` or VS Code
- 🐍 **Python**: parsing reports, automation, plotting
- 📜 **Tcl**: the language almost every EDA tool speaks
- 🌱 **Git & GitHub**: version control for everything you build
- ⚙️ **Make**: running flows reproducibly

</td>
<td width="50%" valign="top">

### 📖 Resources
- 📘 *Microelectronic Circuits*, Sedra & Smith
- 📘 *Fundamentals of Electric Circuits*, Alexander & Sadiku
- 🌐 [The Missing Semester of Your CS Education (MIT)](https://missing.csail.mit.edu/): shell, Git, editors, scripting
- 🌐 [Learn Git Branching](https://learngitbranching.js.org/)
- 🌐 [Tcl Tutorial](https://www.tcl-lang.org/man/tcl/tutorial/tcltutor.html)
- ▶️ [Basics of Control Systems](https://www.youtube.com/playlist?list=PLBlnK6fEyqRjQIKIbGFAopRhZ1mNSv0pM)

</td>
</tr>
</table>

> 🧰 **Set up & reference:** [🐧 Setup Guide](docs/setup-guide.md) · [📋 Linux, Tcl & Python cheat sheet](docs/cheatsheets/linux-tcl-python.md)

Don't skip the scripting. Real tool runs produce log files tens of thousands of lines long, and the engineer who can pull the three lines that matter out of one in a minute is the one people go to for help.

### ✅ Checkpoint
- [ ] I can navigate Linux, write a bash loop, and grep through a 10,000-line log
- [ ] I can write a Python script that parses a text report into a CSV
- [ ] I can commit, branch, merge, and push with Git
- [ ] I can work out an RC circuit's step response by hand

---

<a id="stage-1"></a>

## 💡 Stage 1: Digital Logic & Computer Architecture

> **🎯 Goal:** Think in gates, flip-flops, and state machines, then see how they combine into a processor.

<table>
<tr>
<td width="50%" valign="top">

### 📚 Topics
- 🔢 Number systems, 2's complement, fixed-point
- 🧮 Boolean algebra, K-maps, combinational logic
- ⏲️ Latches vs flip-flops, setup/hold, metastability
- 🔁 Finite state machines (Moore & Mealy)
- ➕ Adders (ripple, CLA), multipliers, shifters
- 🧠 Computer architecture: ISA, datapath, pipelining, hazards
- 🗃️ Memory hierarchy: caches, SRAM, DRAM
- 🚌 Bus protocols intro: APB, AXI, SPI, I²C, UART

</td>
<td width="50%" valign="top">

### ▶️ Watch
- [Digital Logic Design](https://www.youtube.com/playlist?list=PL3_ATDyQLqPhZFbjQa36MqE5MLLUjGYc3)
- [Digital Design for VLSI](https://www.youtube.com/playlist?list=PLZU5hLL_713x0_AV_rVbay0pWmED7992G)
- [Onur Mutlu Lectures: Digital Design & Computer Architecture (ETH Zürich)](https://www.youtube.com/@OnurMutluLectures)
- [MIT 6.004 Computation Structures (OCW)](https://ocw.mit.edu/courses/6-004-computation-structures-spring-2017/)

### 📖 Read
- 📘 *Digital Design and Computer Architecture: RISC-V Edition*, Harris & Harris ⭐
- 📘 *Digital Design*, Mano & Ciletti
- 📘 *Computer Organization and Design: RISC-V Edition*, Patterson & Hennessy

### 🛠️ Practice
- 🌐 [Nand2Tetris](https://www.nand2tetris.org/): build a computer from NAND gates
- 🌐 [HDLBits](https://hdlbits.01xz.net/): bite-size Verilog problems with instant feedback

</td>
</tr>
</table>

**🔁 FSMs are everywhere.** Here is the classic interview warm-up: a Moore machine that raises its output whenever it sees the bit pattern `101` on a serial input, overlaps included. Try writing the RTL for it before you look at anyone else's.

```mermaid
stateDiagram-v2
    direction LR
    [*] --> IDLE
    IDLE --> IDLE : in=0
    IDLE --> GOT1 : in=1
    GOT1 --> GOT1 : in=1
    GOT1 --> GOT10 : in=0
    GOT10 --> IDLE : in=0
    GOT10 --> FOUND : in=1
    FOUND --> GOT1 : in=1
    FOUND --> GOT10 : in=0
    note right of FOUND
        out = 1 only here
    end note
```

### ✅ Checkpoint
- [ ] I can design a sequence-detector FSM and draw its state diagram
- [ ] I can explain setup/hold time and why metastability happens
- [ ] I can trace an instruction through a 5-stage pipeline and spot the hazards

---

<a id="stage-2"></a>

## ⚛️ Stage 2: CMOS & VLSI Fundamentals

> **🎯 Goal:** Understand what is physically happening inside a chip, from a single MOSFET up to a standard cell.

<table>
<tr>
<td width="50%" valign="top">

### 📚 Topics
- 🔬 MOSFET operation, I-V curves, regions of operation
- 📉 Short-channel effects, leakage, FinFET & GAA (nanosheet) devices
- 🔄 The CMOS inverter: VTC, noise margins, delay
- ⚡ Power: dynamic, short-circuit, leakage
- 🧱 Static CMOS, pass-transistor & dynamic logic
- 📏 Logical effort & gate sizing
- ✏️ Stick diagrams, layout, design rules (λ-rules)
- 🏭 Fabrication process flow & the PDK
- 🧩 Standard cells & libraries (`.lib`, `.lef`)
- 💾 SRAM cell & memory basics

</td>
<td width="50%" valign="top">

### ▶️ Watch
- [CMOS Logic Gates Explained](https://www.youtube.com/watch?v=f3zRz0d9XA8)
- [Stick Diagram, Short Channel Effects](https://www.youtube.com/playlist?list=PLrjkTql3jnm8CKYCF0ZHyEFnaL-Homy97)

### 📖 Read
- 📘 *CMOS VLSI Design: A Circuits and Systems Perspective*, Weste & Harris ⭐
- 📘 *Digital Integrated Circuits: A Design Perspective*, Rabaey, Chandrakasan & Nikolić
- 📘 *CMOS: Circuit Design, Layout, and Simulation*, R. Jacob Baker

### 🛠️ Practice
- 🔧 Simulate an inverter's VTC and delay in **ngspice** with the **SKY130** or **IHP SG13G2** PDK
- 🔧 Draw an inverter and a NAND2 layout in **Magic** or **KLayout**, then get them DRC-clean

</td>
</tr>
</table>

The inverter is the "hello world" of this stage. If you really understand its transfer curve (where both transistors conduct, what sets the switching threshold, why the noise margins look the way they do), most of digital circuit design follows from it.

<p align="center"><img src="assets/figures/cmos-inverter.svg" alt="CMOS inverter schematic with PMOS pull-up and NMOS pull-down, alongside its voltage transfer characteristic showing the switching threshold and noise margins" width="90%"/></p>
<p align="center"><sub><i>Figure: The CMOS inverter and its voltage transfer characteristic (VTC).</i></sub></p>

### ✅ Checkpoint
- [ ] I can derive the switching threshold of a CMOS inverter
- [ ] I can explain why GAA transistors replaced FinFETs at the leading edge
- [ ] I can size a chain of gates for minimum delay using logical effort
- [ ] I've drawn a DRC-clean layout of at least one gate

---

<a id="stage-3"></a>

## 💻 Stage 3: RTL Design with Verilog / SystemVerilog

> **🎯 Goal:** Write clean, synthesizable, bug-free RTL that a real team would approve in code review.

<table>
<tr>
<td width="50%" valign="top">

### 📚 Topics
- 📝 Verilog & SystemVerilog syntax for design
- 🧩 Blocking vs non-blocking, `always_ff` / `always_comb`
- 🚫 Synthesizable vs non-synthesizable constructs
- 🔁 FSM coding styles, one-hot vs binary encoding
- 🏃 Pipelining, valid/ready handshakes, back-pressure
- 🌊 **Clock Domain Crossing (CDC)**: synchronizers, async FIFOs, Gray codes
- 🔄 Reset strategies (sync vs async, reset synchronizers)
- 🔋 Low-power RTL: clock gating, power domains (UPF intro)
- 🔍 Linting & coding guidelines

</td>
<td width="50%" valign="top">

### ▶️ Watch
- [RTL Design with Verilog](https://www.youtube.com/playlist?list=PL_3xKnVkfI2itQhCyfnamNYSCHd2KHi4k)
- [Hands-on RTL Design](https://www.youtube.com/playlist?list=PL3Soy1ohxlP1TLpcbYXYcVWItRy_XrUk8)
- [Install a Verilog Simulator](https://www.youtube.com/watch?v=Ubcm996KKhU)
- [Run a Verilog Simulation](https://www.youtube.com/watch?v=9mpRF6bAY1g)

### 📖 Read
- 📘 *Verilog HDL*, Samir Palnitkar
- 📘 *RTL Modeling with SystemVerilog for Simulation and Synthesis*, Stuart Sutherland
- 📄 [Clifford Cummings' SNUG papers](https://www.paradigm-works.com/technical-library) ⭐: required reading on non-blocking assignments, CDC, and async FIFOs (the old Sunburst Design archive, now hosted by Paradigm Works)

### 🛠️ Practice
- 🌐 [HDLBits](https://hdlbits.01xz.net/): finish all of it
- 🌐 [100 Days of RTL](https://github.com/raulbehl/100DaysOfRTL)
- 🌐 [ChipDev](https://chipdev.io/): interview-style hardware problems
- 🌐 [EDA Playground](https://www.edaplayground.com/): run SV/UVM in your browser

</td>
</tr>
</table>

**🌊 Spend extra time on CDC.** CDC bugs usually don't show up in RTL simulation; they show up in the lab, intermittently, after tape-out. The async FIFO below is the standard answer to moving a data stream between two unrelated clocks: each side keeps its own pointer, and the pointers cross over as Gray code through two-flop synchronizers, so only one bit changes at a time.

<p align="center"><img src="assets/figures/async-fifo.svg" alt="Asynchronous FIFO block diagram: dual-port memory between a write clock domain and a read clock domain, with Gray-coded pointers crossing through two-flop synchronizers to generate full and empty flags" width="90%"/></p>
<p align="center"><sub><i>Figure: An asynchronous FIFO with Gray-coded pointers synchronized across clock domains.</i></sub></p>

> 🧪 **Try it:** [01 Counter](examples/01-counter/) · [02 UART](examples/02-uart/) · [03 Sync FIFO](examples/03-sync-fifo/) · [04 Async FIFO](examples/04-async-fifo/) &nbsp;|&nbsp; 📋 [SystemVerilog cheat sheet](docs/cheatsheets/systemverilog.md)

### ✅ Checkpoint
- [ ] My RTL is lint-clean with `verilator --lint-only -Wall`
- [ ] I can design an async FIFO and explain why the pointers are Gray-coded
- [ ] I can account for every latch my code infers (ideally there are none)
- [ ] I've built a UART, an SPI master, and a parameterized FIFO

---

<a id="stage-4"></a>

## 🧪 Stage 4: Functional Verification

> **🎯 Goal:** Find the bugs before silicon does. Verification is commonly quoted at **50–70% of total design effort**, and it is the most common entry-level role.

<table>
<tr>
<td width="50%" valign="top">

### 📚 Topics
- 🧪 Testbench architecture: driver, monitor, scoreboard
- 🧱 SystemVerilog OOP: classes, inheritance, polymorphism
- 🎲 Constrained-random stimulus
- 📊 Functional & code coverage, coverage closure
- ✅ **SystemVerilog Assertions (SVA)**
- 🏛️ **UVM**: components, sequences, TLM, factory, config DB, RAL
- 🐍 **cocotb**: Python-based verification, growing quickly
- 🔐 **Formal verification**: property checking, equivalence checking
- 🗂️ Verification planning & regression management

</td>
<td width="50%" valign="top">

### 📖 Read
- 📘 *SystemVerilog for Verification*, Chris Spear & Greg Tumbush ⭐
- 📘 *The UVM Primer*, Ray Salemi
- 📘 *A Practical Guide to Adopting the Universal Verification Methodology*, Rosenberg & Meade
- 📘 *Formal Verification: An Essential Toolkit for Modern VLSI Design*, Seligman, Schubert & Kumar

### 🌐 Learn Online
- [ChipVerify](https://www.chipverify.com/): SV & UVM tutorials with examples
- [Verification Academy (Siemens)](https://verificationacademy.com/): UVM cookbook & courses
- [cocotb docs](https://docs.cocotb.org/)
- [SymbiYosys](https://github.com/YosysHQ/sby): open-source formal verification

</td>
</tr>
</table>

Almost every testbench you'll see, UVM or not, has the same shape. Stimulus goes in through a driver, monitors watch the pins without touching them, a reference model predicts what *should* happen, and the scoreboard compares the two:

```mermaid
flowchart LR
    SEQ["🎲 Sequence<br/>(constrained random)"] --> DRV["🚗 Driver"]
    DRV --> DUT[["🧩 DUT"]]
    DRV -.-> IMON["👀 Input monitor"]
    DUT --> OMON["👀 Output monitor"]
    IMON --> REF["📐 Reference model"]
    REF --> SB{"⚖️ Scoreboard"}
    OMON --> SB
    IMON --> COV["📊 Coverage"]
    SB --> RES(["✅ Pass / ❌ Fail"])

    classDef stim fill:#1d4ed8,stroke:#60a5fa,color:#fff
    classDef dut fill:#b45309,stroke:#fbbf24,color:#fff
    classDef check fill:#15803d,stroke:#4ade80,color:#fff
    class SEQ,DRV stim
    class DUT dut
    class IMON,OMON,REF,SB,COV,RES check
```

> 🧪 **Try it:** [03 Sync FIFO](examples/03-sync-fifo/): random testbench, **SymbiYosys formal proof**, and a **cocotb** test &nbsp;|&nbsp; 📋 [UVM cheat sheet](docs/cheatsheets/uvm.md)

### ✅ Checkpoint
- [ ] I can build a layered SV testbench with a self-checking scoreboard
- [ ] I can explain the UVM phases and when `build_phase` runs relative to `connect_phase`
- [ ] I can write SVA for a valid/ready handshake
- [ ] I've reached 100% functional coverage on a small design and know what that does (and doesn't) prove

---

<a id="stage-5"></a>

## ⏱️ Stage 5: Synthesis, STA & DFT

> **🎯 Goal:** Turn RTL into gates that meet timing, and make sure those gates can be tested after manufacturing.

<table>
<tr>
<td width="50%" valign="top">

### 📚 Topics
**⚙️ Logic Synthesis**
- RTL → gate-level netlist, technology mapping
- Constraints in **SDC**: clocks, I/O delays, false/multicycle paths
- Area/power/timing trade-offs

**⏱️ Static Timing Analysis**
- Setup/hold checks, slack, critical paths
- Clock skew, jitter, uncertainty, latency
- OCV, AOCV, POCV · PVT corners & MMMC
- Crosstalk & SI-aware timing

**🧬 Design for Test (DFT)**
- Fault models (stuck-at, transition)
- Scan insertion, ATPG, compression
- MBIST, boundary scan (JTAG / IEEE 1149.1)

</td>
<td width="50%" valign="top">

### ▶️ Watch
- [Synthesis](https://www.youtube.com/playlist?list=PLF8E2AE471A823349)
- [Physical Design & STA](https://www.youtube.com/playlist?list=PLLy_2iUCG87Bny6CcGkCanvlHuXwr4-_W)

### 📖 Read
- 📘 *Static Timing Analysis for Nanometer Designs*, Bhasker & Chadha ⭐
- 📘 *Constraining Designs for Synthesis and Timing Analysis*, Gangadharan & Churiwala
- 📘 *Essentials of Electronic Testing*, Bushnell & Agrawal

### 🛠️ Practice
- 🔧 Synthesize your RTL with **Yosys** and read the netlist
- 🔧 Write an SDC file and run **OpenSTA** on it
- 🔧 Fix a setup violation by pipelining, then explain what it cost you

</td>
</tr>
</table>

Every timing question comes back to one picture: data launched on one clock edge has to arrive and settle *before* the setup window of the next capturing edge, and must stay stable until the hold window after it closes. Learn to draw this from memory.

<p align="center"><img src="assets/figures/setup-hold-timing.svg" alt="Flip-flop timing diagram: D must be stable from the setup time before the rising clock edge until the hold time after it, Q changes one clock-to-Q delay after the edge, and an inset shows a setup violation that risks metastability" width="90%"/></p>
<p align="center"><sub><i>Figure: Setup and hold windows around the capturing clock edge.</i></sub></p>

> 📋 **Reference:** [STA & SDC cheat sheet](docs/cheatsheets/sta-sdc.md) &nbsp;|&nbsp; 🧪 A commented SDC file: [examples/05-asic-flow/constraints.sdc](examples/05-asic-flow/constraints.sdc)

### ✅ Checkpoint
- [ ] I can compute setup and hold slack by hand for a register-to-register path
- [ ] I know why hold violations are fixed *after* CTS
- [ ] I can write constraints for a design with two asynchronous clocks
- [ ] I can explain how a scan chain turns sequential test into combinational test

---

<a id="stage-6"></a>

## 🏗️ Stage 6: Physical Design

> **🎯 Goal:** Take a netlist all the way to a manufacturable layout (GDSII): **RTL → GDS**.

```mermaid
flowchart LR
    N["📄 Netlist + SDC"] --> FP["🧱 Floorplan"]
    FP --> PP["⚡ Power Plan"]
    PP --> PL["📍 Placement"]
    PL --> CTS["🌳 Clock Tree<br/>Synthesis"]
    CTS --> RT["🛣️ Routing"]
    RT --> SO["✅ Signoff<br/>STA · DRC · LVS<br/>IR/EM · Antenna"]
    SO --> GDS[("💾 GDSII")]

    classDef input fill:#1e293b,stroke:#64748b,color:#f8fafc
    classDef step fill:#6d28d9,stroke:#a78bfa,color:#fff
    classDef out fill:#15803d,stroke:#4ade80,color:#fff
    class N input
    class FP,PP,PL,CTS,RT,SO step
    class GDS out
```

The floorplan is where most of the later pain is decided. Put the macros in the wrong place and no amount of clever routing will save you, so learn to read one:

<p align="center"><img src="assets/figures/floorplan.svg" alt="Chip floorplan anatomy: a ring of I/O pads, the core area with standard-cell rows, hard macros (SRAM, PLL, ADC) with keep-out halos, a VDD/VSS power-strap mesh, and an H-tree clock network" width="90%"/></p>
<p align="center"><sub><i>Figure: Anatomy of a chip floorplan: I/O pads, core rows, macros, power grid, and clock tree.</i></sub></p>

<table>
<tr>
<td width="50%" valign="top">

### 📚 Topics
- 🧱 Floorplanning, macro placement, IO planning
- ⚡ Power planning: rings, straps, IR drop
- 📍 Placement & optimization
- 🌳 Clock tree synthesis (CTS), useful skew
- 🛣️ Global & detailed routing, congestion
- 🔍 Parasitic extraction (SPEF)
- ✅ Signoff: STA, DRC, LVS, antenna, IR/EM
- 🔋 Low-power implementation (UPF/CPF, multi-voltage)
- 🧊 Advanced nodes: multi-patterning, backside power, 3D-IC

</td>
<td width="50%" valign="top">

### 📖 Read
- 📘 *VLSI Physical Design: From Graph Partitioning to Timing Closure*, Kahng, Lienig, Markov & Hu ⭐
- 📘 *Physical Design Essentials*, Khosrow Golshan

### 🛠️ Practice: Free, Real Flows 🎉
- 🔧 [LibreLane](https://github.com/librelane/librelane): the successor to OpenLane, maintained under the FOSSi Foundation
- 🔧 [OpenROAD-flow-scripts](https://github.com/The-OpenROAD-Project/OpenROAD-flow-scripts)
- 🔧 [KLayout](https://www.klayout.de/): view and check your GDS
- 🎓 [Zero to ASIC Course](https://www.zerotoasiccourse.com/): Matt Venn's hands-on course

</td>
</tr>
</table>

> [!IMPORTANT]
> 📢 **OpenLane → LibreLane.** Efabless shut down in early 2025. Its OpenLane 2 flow lives on as **[LibreLane](https://github.com/librelane/librelane)** under the [FOSSi Foundation](https://fossi-foundation.org/librelane/). Older tutorials that use `openlane` still teach the right concepts, but install LibreLane for new work.

> 🧪 **Try it:** [05 ASIC Flow](examples/05-asic-flow/): a PWM generator taken from RTL to GDSII with LibreLane on SKY130

### ✅ Checkpoint
- [ ] I've taken a small design from RTL to a DRC/LVS-clean GDS
- [ ] I can explain what causes congestion and three ways to fix it
- [ ] I can read a timing report and tell whether the problem is placement, CTS, or routing

---

<a id="stage-7"></a>

## 🎛️ Stage 7: Analog & Mixed-Signal Design

> **🎯 Goal:** Design the circuits that connect chips to the real world: amplifiers, data converters, clocks, and power.

<table>
<tr>
<td width="50%" valign="top">

### 📚 Topics
- 📈 Small-signal models, single-stage amplifiers
- 🪞 Current mirrors, differential pairs
- 🔊 Operational amplifiers & OTAs, frequency compensation
- 🔁 Feedback & stability (phase margin)
- 🌫️ Noise analysis
- 📐 **g<sub>m</sub>/I<sub>D</sub> design methodology**
- 🌡️ Bandgap references, LDOs, **Power Management ICs (PMICs)**
- 🎚️ Filters & oscillators
- 🔄 Data converters: ADC & DAC architectures
- ⏰ PLLs & clock generation
- 🧲 Analog layout: matching, common-centroid, guard rings
- 🧮 PVT corners & Monte Carlo analysis

</td>
<td width="50%" valign="top">

### ▶️ Watch
- [Analog Circuit Fundamentals](https://www.youtube.com/playlist?list=PLyYrySVqmyVPzvVlPW-TTzHhNWg1J_0LU)
- [Intro to PMIC](https://www.youtube.com/playlist?list=PLyqSpQzTE6M9UpgVUKY3QKnVVlcqFrMM1)
- [Working with Cadence Virtuoso](https://www.youtube.com/watch?v=_1b-n0m3PX4)

### 📖 Read
- 📘 *Design of Analog CMOS Integrated Circuits*, Behzad Razavi ⭐
- 📘 *CMOS Analog Circuit Design*, Allen & Holberg
- 📘 *Analysis and Design of Analog Integrated Circuits*, Gray, Hurst, Lewis & Meyer
- 📘 *Systematic Design of Analog CMOS Circuits (g<sub>m</sub>/I<sub>D</sub>)*, Jespers & Murmann
- 📘 *The Art of Analog Layout*, Alan Hastings

### 🛠️ Practice
- 🔧 [Xschem](https://xschem.sourceforge.io/stefan/index.html) + [ngspice](https://ngspice.sourceforge.io/): open-source schematic capture and simulation
- 🔧 [IIC-OSIC-TOOLS](https://github.com/iic-jku/IIC-OSIC-TOOLS): one Docker image with the whole analog + digital open-source stack

</td>
</tr>
</table>

The two-stage Miller op-amp is the circuit most analog engineers design first, and it's still a favorite interview topic. A differential pair gives you gain, a common-source second stage gives you more gain and output swing, and the compensation capacitor across the second stage keeps the whole thing stable. Analog rewards patience: do the hand analysis first, then use the simulator to check it, never the other way round.

<p align="center"><img src="assets/figures/two-stage-opamp.svg" alt="Two-stage Miller-compensated CMOS op-amp schematic: NMOS differential input pair with PMOS current-mirror load and tail current source, PMOS common-source second stage, and a Miller capacitor with series nulling resistor between the stages" width="90%"/></p>
<p align="center"><sub><i>Figure: A two-stage CMOS op-amp with Miller compensation.</i></sub></p>

### ✅ Checkpoint
- [ ] I can find the gain, poles, and output swing of a 5-transistor OTA by hand
- [ ] I can design a two-stage op-amp with Miller compensation and ≥60° phase margin
- [ ] I can size transistors with g<sub>m</sub>/I<sub>D</sub> lookup tables
- [ ] I've run Monte Carlo and corner simulations and can interpret the spread

---

<a id="stage-8"></a>

## 🔌 Stage 8: FPGA Prototyping

> **🎯 Goal:** See your RTL run on real hardware. Nothing teaches timing and debugging faster than a design that works in simulation and fails on the board.

<table>
<tr>
<td width="50%" valign="top">

### 📚 Topics
- 🧱 FPGA architecture: LUTs, FFs, BRAM, DSP slices, clocking
- 🛠️ Vendor flows: synthesis, implementation, bitstream
- ⏱️ Timing constraints (XDC/SDC) on FPGAs
- 🔍 On-chip debug: ILA / SignalTap
- 🧩 IP integration, AXI interconnect
- 🖥️ SoC FPGAs (Arm + fabric), soft cores (RISC-V)
- 🧪 FPGA as an ASIC prototyping platform

</td>
<td width="50%" valign="top">

### 🛠️ Tools
- 🏢 **AMD Vivado** · **Altera Quartus**: free editions available
- 🆓 [Yosys](https://yosyshq.net/yosys/) + [nextpnr](https://github.com/YosysHQ/nextpnr): fully open-source FPGA flow
- 📦 [OSS CAD Suite](https://github.com/YosysHQ/oss-cad-suite-build): one download with Yosys, nextpnr, Verilator, Icarus, GTKWave, SymbiYosys, and more

### 💸 Budget-Friendly Boards
- 🟢 **Sipeed Tang Nano 9K / 20K**: very cheap, works with open tools
- 🟢 **iCEBreaker / iCESugar** (Lattice iCE40): fully open toolchain
- 🔵 **Digilent Basys 3 / Arty A7** (AMD Artix-7): classic university boards

</td>
</tr>
</table>

### ✅ Checkpoint
- [ ] I've run a UART + LED/7-segment project on a real board
- [ ] I've debugged a design with an on-chip logic analyzer
- [ ] I've closed timing on a design with at least one PLL-generated clock

---

<a id="toolbox"></a>

## 🛠️ The Open-Source Silicon Toolbox

Commercial tools from Cadence, Synopsys, and Siemens are expensive and hard to get outside a company or university. The good news: **open-source tools now cover the whole flow, from RTL to a manufactured chip**, and the concepts transfer directly to the commercial tools you'll use at work.

🐧 **Step-by-step installation:** [Setup Guide](docs/setup-guide.md)

| Category | 🆓 Open-Source | 🏢 Industry Equivalent |
|:--|:--|:--|
| 📝 **Simulation** | [Icarus Verilog](https://steveicarus.github.io/iverilog/), [Verilator](https://www.veripool.org/verilator/) | Synopsys VCS, Cadence Xcelium, Siemens Questa |
| 🌊 **Waveforms** | [GTKWave](https://github.com/gtkwave/gtkwave), [Surfer](https://surfer-project.org/) | Verdi, SimVision |
| 🐍 **Verification** | [cocotb](https://www.cocotb.org/), [SymbiYosys](https://github.com/YosysHQ/sby) | UVM on commercial sims, JasperGold, VC Formal |
| ⚙️ **Synthesis** | [Yosys](https://yosyshq.net/yosys/) | Design Compiler, Genus |
| ⏱️ **STA** | [OpenSTA](https://github.com/The-OpenROAD-Project/OpenSTA) | PrimeTime, Tempus |
| 🏗️ **Place & Route** | [OpenROAD](https://theopenroadproject.org/), [LibreLane](https://github.com/librelane/librelane) | Innovus, Fusion Compiler |
| 📐 **Layout / DRC / LVS** | [Magic](https://opencircuitdesign.com/magic/), [KLayout](https://www.klayout.de/), [Netgen](https://opencircuitdesign.com/netgen/) | Virtuoso, Calibre |
| 🎛️ **Analog** | [Xschem](https://xschem.sourceforge.io/stefan/index.html), [ngspice](https://ngspice.sourceforge.io/) | Virtuoso ADE, Spectre, HSPICE |
| 🐳 **All-in-one** | [IIC-OSIC-TOOLS](https://github.com/iic-jku/IIC-OSIC-TOOLS), [OSS CAD Suite](https://github.com/YosysHQ/oss-cad-suite-build) | Vendor suites bundle these |

### 🏭 Open PDKs (real process technologies, free to use)

| PDK | Node | Foundry |
|:--|:--:|:--|
| [SKY130](https://github.com/google/skywater-pdk) | 130 nm | SkyWater |
| [GF180MCU](https://github.com/google/gf180mcu-pdk) | 180 nm | GlobalFoundries |
| [IHP SG13G2](https://github.com/IHP-GmbH/IHP-Open-PDK) | 130 nm SiGe BiCMOS | IHP |

### 💾 Tape Out Your Own Chip

Yes, really. Getting **your own design manufactured** now costs a small fraction of what it used to:

- 🧩 **[Tiny Tapeout](https://tinytapeout.com/)**: share a chip with hundreds of other designers. The best starting point for beginners; shuttles currently run on IHP SG13G2 and GF180MCU.
- 🏭 **[wafer.space](https://wafer.space/)**: low-cost GF180MCU runs.
- 🏭 **[ChipFoundry](https://chipfoundry.io/)**: SKY130 shuttles, started by Efabless' founders.

> [!TIP]
> 🏆 **"I taped out a chip"** stands out on a fresher's résumé, and interviewers almost always ask about it. Tiny Tapeout designs can be written in Verilog or drawn as analog layouts, and the community is very welcoming to first-timers.

---

<a id="projects"></a>

## 🪜 Project Ladder

Build these roughly in order. Push **every one** to GitHub with a README, a testbench, and waveform screenshots. When I review a fresher's portfolio, three finished, well-tested projects beat ten half-done ones every time. 📸

<details>
<summary><b>🥉 Beginner: Get Your Hands Dirty</b></summary>

| # | Project | You'll learn |
|:--:|:--|:--|
| 1 | 🔢 Counters, shift registers, LFSR | Sequential logic basics |
| 2 | 🚦 Traffic light controller | FSM design |
| 3 | ➕ ALU (8/16/32-bit) | Datapath, testbenches |
| 4 | 📡 UART transmitter + receiver | Baud generation, oversampling |
| 5 | 📦 Synchronous FIFO (parameterized) | Full/empty logic, parameters |
| 6 | 🎛️ PWM generator & debouncer | Real-world I/O on FPGA |

</details>

<details>
<summary><b>🥈 Intermediate: Think Like an Engineer</b></summary>

| # | Project | You'll learn |
|:--:|:--|:--|
| 1 | 🌊 **Asynchronous FIFO** with Gray-code pointers | CDC, which comes up in almost every interview |
| 2 | 🔄 SPI / I²C master | Protocol design |
| 3 | 🚌 APB or AXI4-Lite slave + register file | Bus protocols, address decoding |
| 4 | 🧪 **UVM or cocotb testbench** for #3 | Industry verification flow |
| 5 | ✖️ Pipelined multiplier / MAC unit | Pipelining, timing closure |
| 6 | 🏗️ RTL → GDS of your UART with LibreLane | The full ASIC flow |
| 7 | 🎛️ 5T OTA / two-stage op-amp in Xschem + ngspice | Analog design flow |

</details>

<details>
<summary><b>🥇 Advanced: Résumé Headliners</b></summary>

| # | Project | You'll learn |
|:--:|:--|:--|
| 1 | 🧠 **5-stage pipelined RISC-V core** (RV32I) | Architecture, hazards, forwarding |
| 2 | 🗃️ Direct-mapped / set-associative cache | Memory systems |
| 3 | 🔲 Systolic-array matrix multiplier (accelerator) | Dataflow architecture, a hot interview topic |
| 4 | 🔐 AES or SHA-256 crypto core | Complex datapaths, verification |
| 5 | 🔍 Formal proof of your FIFO / arbiter | Formal methods |
| 6 | 🔄 SAR ADC or bandgap reference | Mixed-signal design |
| 7 | 💾 **Tape out on [Tiny Tapeout](https://tinytapeout.com/)** | Real silicon 🎉 |

**🔭 Study these open-source designs:** [PicoRV32](https://github.com/YosysHQ/picorv32) · [lowRISC Ibex](https://github.com/lowRISC/ibex) · [OpenTitan](https://opentitan.org/) · [CVA6](https://github.com/openhwfoundation/cva6)

</details>

---

<a id="trends"></a>

## 🔥 What's Hot in 2026

You don't need to be an expert in any of these as a fresher, but interviewers like candidates who can talk sensibly about where the industry is heading:

| 🔥 Trend | 💬 Why it matters |
|:--|:--|
| 🚀 **Accelerators & data-center chips** | GPUs, NPUs, and custom accelerators drive much of today's new design work. Systolic arrays, HBM, and high-bandwidth interconnect are core skills. |
| 🧩 **Chiplets & UCIe** | Big chips are increasingly built from smaller dies. **UCIe** is the open die-to-die standard (3.0 released in 2025). |
| 🧊 **Advanced packaging & 3D-IC** | 2.5D interposers (e.g., CoWoS), hybrid bonding, and 3D stacking are now part of system design, not an afterthought. |
| 🔬 **GAA transistors** | Gate-all-around nanosheets have replaced FinFETs at the leading edge: **TSMC N2** and **Intel 18A** entered volume production in late 2025. |
| ⚡ **Backside power delivery** | Power is routed underneath the transistors (Intel PowerVia, TSMC A16), which changes physical design and IR-drop analysis. |
| 🔓 **RISC-V** | An open ISA used everywhere from microcontrollers to data-center chips, and an excellent learning platform. |
| 🆓 **Open-source silicon** | Open PDKs, LibreLane/OpenROAD, and Tiny Tapeout have made it possible for students to tape out real chips. |
| 🛡️ **Hardware security** | Side-channel resistance, root-of-trust (e.g., OpenTitan), and post-quantum crypto in silicon. |
| 🔋 **Power & thermal** | Almost every design is power-limited now, so low-power techniques are a requirement, not a bonus. |

---

<a id="interviews"></a>

## 🎯 Acing Your VLSI Interview

### 🗂️ What They Ask (by role)

| Role | Hot Topics 🔥 |
|:--|:--|
| 💻 **RTL Design** | FSMs, CDC & async FIFO, clock gating, blocking vs non-blocking, latches, FIFO depth calculation |
| 🧪 **DV** | SV OOP, constraints, coverage, UVM phases/factory/sequences, SVA, "write a testbench for X" |
| ⏱️ **STA / PD** | Setup/hold, slack math, OCV, CTS, congestion, IR drop, DRC/LVS, crosstalk |
| 🧬 **DFT** | Scan, stuck-at faults, ATPG, MBIST, JTAG |
| 🎛️ **Analog** | MOSFET regions, small-signal gain, mirrors, op-amp stability, noise, bandgap |
| 🌍 **Everyone** | Digital logic puzzles, CMOS inverter, your own projects (**in depth**), Linux, scripting |

📝 **[➡️ Practice with the interview question bank](docs/interview-questions.md)** &nbsp;•&nbsp; 💼 **[Résumé, portfolio & job-search tips](docs/career-guide.md)**

### ▶️ Watch These
- [Live VLSI Mock Interviews](https://www.youtube.com/playlist?list=PLFXvEi07abL1u-bOQTnImXr0z8LWUPbbC)
- [VLSI Interview Preparation Tutorials](https://www.youtube.com/playlist?list=PL0E9jhuDlj9qdn1jjEbrMEOotTLkQa-q_)
- [Interview Tips for Design Verification Roles](https://www.youtube.com/watch?v=oWONWyop_sM)

### 🏆 Interview Tips
- 🗣️ **Think out loud.** Interviewers care about how you reason, not only the final answer. A wrong answer with clear reasoning often scores better than a right one you can't explain.
- 📂 **Know your projects completely.** Expect "why did you do it that way?" for every design decision on your résumé.
- ✏️ **Practice on paper or a whiteboard.** Draw timing diagrams and circuits by hand until it feels natural.
- 🧮 **Be quick at slack math.** STA questions come up even for non-STA roles.
- 🤔 **Ask good questions at the end**, about the team's flow, tools, and tape-out schedule.

---

<a id="bangladesh"></a>

## 🇧🇩 VLSI in Bangladesh

The industry here is still small, but it is **growing quickly**. 🌱 Local design companies deliver work for global clients, and universities are adding VLSI labs and courses every year.

### 🏢 Where to Look
- **Ulkasemi**: one of the longest-running local design houses, with global clients
- **Neural Semiconductor**: analog/mixed-signal, verification, PD, and DFT; partners with many universities
- **PrimeSilicon**: chip design services
- Plus a growing list of smaller design, EDA-support, and testing companies. Check LinkedIn regularly. 🔎

> [!NOTE]
> 📋 Company details change. Always check current openings and requirements on the official career pages.

### 🎓 Learning & Career Support
- 🧑‍💼 **[A Comprehensive Guide for VLSI Job Aspirants in Bangladesh](https://unive.com.bd/blogs/a-comprehensive-guide-for-vlsi-job-aspirants-in-bangladesh)**: read this when you're nearly job-ready
- ⚡ **[Unive](https://unive.com.bd/)**: pair this roadmap with Unive's platform for:
  - 📊 **Skill assessments**: see exactly where you stand
  - 🎯 **Personalized learning paths**: training aimed at your gaps
  - 🏆 **Certifications**: proof of your skills for employers
  - 🔁 **Continuous feedback**: keep improving

### 💡 Local Tips
- 🏫 Use your university's **Cadence/Synopsys lab licenses** while you still have access
- 🤝 Join your university's **IEEE student branch** and VLSI clubs
- 💼 Reach out to engineers on **LinkedIn**; a short, specific question usually gets a kind reply
- 🧪 Commercial tools are hard to get at home, so the **open-source flow** is how you practice

---

<a id="communities"></a>

## 🌐 Communities & Staying Current

| | Community | What's there |
|:--:|:--|:--|
| 💬 | [r/chipdesign](https://www.reddit.com/r/chipdesign/) | Career advice, design discussion |
| 💬 | [r/FPGA](https://www.reddit.com/r/FPGA/) | FPGA help & projects |
| 🧩 | [Tiny Tapeout](https://tinytapeout.com/) | A very active Discord community |
| 🔓 | [FOSSi Foundation](https://fossi-foundation.org/) | Open-source silicon news, ORConf & Latch-Up conferences |
| 🏛️ | [CHIPS Alliance](https://www.chipsalliance.org/) | Open hardware projects & tools |
| 🧠 | [RISC-V International](https://riscv.org/) | The open ISA ecosystem |
| 📰 | [SemiWiki](https://semiwiki.com/) · [Semiconductor Engineering](https://semiengineering.com/) | Industry news & technical analysis |

📖 **New to the jargon?** See the **[🔤 VLSI Glossary](docs/glossary.md)**. &nbsp;•&nbsp; 📚 **All the books in one place:** [Bookshelf](docs/bookshelf.md)

---

<a id="contributing"></a>

## 🤝 Contributing

Found a broken link, know a great resource, or have local insight to share? **Contributions are very welcome.** 💖

👉 Read the **[Contributing Guide](CONTRIBUTING.md)** to get started.

---

<div align="center">

### ⭐ If this roadmap helps you, star it and share it with a friend ⭐

**Start today. Stay consistent. Tape out your future.** 🚀

🔗 Originally curated by [Unive](https://unive.com.bd/) • Built with 💙 for the Bangladeshi VLSI community and learners everywhere

<sub>📜 Guides and figures: <a href="LICENSE-DOCS">CC BY 4.0</a> · Example code: <a href="LICENSE-CODE">MIT</a></sub>

</div>
