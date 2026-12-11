<div align="center">

# 📚 The VLSI Bookshelf

**The textbooks working engineers actually keep on their desks, grouped by area.** 📖

[⬅️ Back to the Roadmap](../README.md)

</div>

---

**Legend:** 🟢 Beginner · 🟡 Intermediate · 🔴 Advanced · ⭐ Must-read

> [!TIP]
> 📖 You don't need to read everything. Pick **one ⭐ book per stage** and work through its problems; reading without doing the exercises is mostly wasted time. Check your university library first, since most of these are standard course texts. Use the latest edition you can get, but an edition or two older is fine for fundamentals.

## 🧭 Reading Path

Everyone reads the first three, in this order. After that, follow your track:

```mermaid
flowchart LR
    SS["⭐ Microelectronic Circuits<br/>Sedra & Smith"] --> HH["⭐ Digital Design and Computer Architecture<br/>Harris & Harris"]
    HH --> WH["⭐ CMOS VLSI Design<br/>Weste & Harris"]
    WH --> SU["⭐ RTL Modeling with SystemVerilog<br/>Sutherland + Cummings papers"]
    SU --> ST["⭐ SystemVerilog for Verification<br/>Spear & Tumbush"]
    SU --> BC["⭐ Static Timing Analysis<br/>Bhasker & Chadha"]
    BC --> KA["⭐ VLSI Physical Design<br/>Kahng et al."]
    SS --> PI["⭐ Semiconductor Device Fundamentals<br/>Pierret"]
    PI --> RZ["⭐ Design of Analog CMOS ICs<br/>Razavi"]
    WH --> RZ

    classDef core fill:#b45309,stroke:#fbbf24,color:#fff
    classDef digital fill:#1d4ed8,stroke:#60a5fa,color:#fff
    classDef dv fill:#15803d,stroke:#4ade80,color:#fff
    classDef pd fill:#6d28d9,stroke:#a78bfa,color:#fff
    classDef analog fill:#be185d,stroke:#f472b6,color:#fff
    class SS,HH,WH core
    class SU digital
    class ST dv
    class BC,KA pd
    class PI,RZ analog
```

<sub>🟧 Everyone · 🟦 RTL design · 🟩 Verification · 🟪 Synthesis, STA & PD · 🟥 Devices & analog</sub>

## 🔌 Circuits & Electronics

| Book | Author(s) | Level |
|:--|:--|:--:|
| *Fundamentals of Electric Circuits* | Alexander & Sadiku | 🟢 |
| *Microelectronic Circuits* ⭐ | Sedra & Smith | 🟢 |
| *The Art of Electronics* | Horowitz & Hill | 🟢🟡 |

## 🔋 Semiconductor Devices

| Book | Author(s) | Level |
|:--|:--|:--:|
| *Semiconductor Device Fundamentals* ⭐ | Robert Pierret | 🟢🟡 |
| *Solid State Electronic Devices* | Streetman & Banerjee | 🟢🟡 |
| *Fundamentals of Modern VLSI Devices* | Taur & Ning | 🔴 |

## 💡 Digital Logic & Computer Architecture

| Book | Author(s) | Level |
|:--|:--|:--:|
| *Digital Design* | Mano & Ciletti | 🟢 |
| *Digital Design and Computer Architecture: RISC-V Edition* ⭐ | Harris & Harris | 🟢🟡 |
| *Computer Organization and Design: RISC-V Edition* | Patterson & Hennessy | 🟡 |
| *Computer Architecture: A Quantitative Approach* | Hennessy & Patterson | 🔴 |

## ⚛️ CMOS & VLSI

| Book | Author(s) | Level |
|:--|:--|:--:|
| *CMOS VLSI Design: A Circuits and Systems Perspective* ⭐ | Weste & Harris | 🟡 |
| *Digital Integrated Circuits: A Design Perspective* | Rabaey, Chandrakasan & Nikolić | 🟡 |
| *CMOS: Circuit Design, Layout, and Simulation* | R. Jacob Baker | 🟡🔴 |

## 💻 RTL Design (Verilog / SystemVerilog)

| Book | Author(s) | Level |
|:--|:--|:--:|
| *Verilog HDL* | Samir Palnitkar | 🟢 |
| *RTL Modeling with SystemVerilog for Simulation and Synthesis* ⭐ | Stuart Sutherland | 🟡 |
| *Advanced Chip Design: Practical Examples in Verilog* | Kishore Mishra | 🟡🔴 |
| 📄 [Cummings' SNUG papers](https://www.paradigm-works.com/technical-library) ⭐ | Clifford Cummings | 🟡 |

## 🧪 Verification

| Book | Author(s) | Level |
|:--|:--|:--:|
| *SystemVerilog for Verification* ⭐ | Spear & Tumbush | 🟡 |
| *The UVM Primer* | Ray Salemi | 🟡 |
| *A Practical Guide to Adopting the Universal Verification Methodology (UVM)* | Rosenberg & Meade | 🟡🔴 |
| *SystemVerilog Assertions and Functional Coverage* | Ashok Mehta | 🟡 |
| *Formal Verification: An Essential Toolkit for Modern VLSI Design* | Seligman, Schubert & Kumar | 🔴 |

## ⏱️ Synthesis, STA & DFT

| Book | Author(s) | Level |
|:--|:--|:--:|
| *Static Timing Analysis for Nanometer Designs* ⭐ | Bhasker & Chadha | 🟡 |
| *Constraining Designs for Synthesis and Timing Analysis* | Gangadharan & Churiwala | 🟡 |
| *Essentials of Electronic Testing for Digital, Memory and Mixed-Signal VLSI Circuits* | Bushnell & Agrawal | 🟡🔴 |

## 🏗️ Physical Design

| Book | Author(s) | Level |
|:--|:--|:--:|
| *VLSI Physical Design: From Graph Partitioning to Timing Closure* ⭐ | Kahng, Lienig, Markov & Hu | 🟡🔴 |
| *Physical Design Essentials: An ASIC Design Implementation Perspective* | Khosrow Golshan | 🟡 |
| *Low Power Methodology Manual: For System-on-Chip Design* | Keating, Flynn, Aitken, Gibbons & Shi | 🔴 |

## 🎛️ Analog & Mixed-Signal

| Book | Author(s) | Level |
|:--|:--|:--:|
| *Design of Analog CMOS Integrated Circuits* ⭐ | Behzad Razavi | 🟡 |
| *CMOS Analog Circuit Design* | Allen & Holberg | 🟡 |
| *Analysis and Design of Analog Integrated Circuits* | Gray, Hurst, Lewis & Meyer | 🔴 |
| *Systematic Design of Analog CMOS Circuits (g<sub>m</sub>/I<sub>D</sub>)* | Jespers & Murmann | 🔴 |
| *Analog Integrated Circuit Design* | Carusone, Johns & Martin | 🟡🔴 |
| *The Art of Analog Layout* | Alan Hastings | 🟡 |
| *Data Converters* | Maloberti | 🔴 |
| *Design of CMOS Phase-Locked Loops* | Behzad Razavi | 🔴 |

## 🔧 FPGA

| Book | Author(s) | Level |
|:--|:--|:--:|
| *FPGA Prototyping by SystemVerilog Examples* | Pong P. Chu | 🟢🟡 |

## 📡 RF, Memory, High-Speed & More

See the **[🧭 Specializations](specializations.md)** page for books on RF, memory, SerDes, power, packaging, architecture, security, and photonics.

---

<div align="center">

🙌 Know a great book that's missing? [Suggest it!](../CONTRIBUTING.md)

[⬅️ Back to the Roadmap](../README.md)

</div>
