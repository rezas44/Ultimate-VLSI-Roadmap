<div align="center">

# 🔤 VLSI Glossary

**The acronyms you'll hear on day one, explained simply.** 📖

[⬅️ Back to the Roadmap](../README.md)

</div>

---

## 🗺️ Where Each Term Lives in the Flow

```mermaid
flowchart LR
    subgraph SPEC["📝 Spec & RTL"]
      direction TB
      S1["RTL · HDL · IP · SoC"]
      S2["CDC · FSM · AXI/APB"]
    end
    subgraph VER["🧪 Verification"]
      direction TB
      V1["DV · UVM · SVA"]
      V2["Coverage · Formal"]
    end
    subgraph SYN["⚙️ Synthesis, STA & DFT"]
      direction TB
      Y1["SDC · .lib · Netlist"]
      Y2["STA · Slack · WNS/TNS · OCV · MMMC"]
      Y3["DFT · Scan · ATPG · MBIST"]
    end
    subgraph PD["🏗️ Physical Design"]
      direction TB
      P1["Floorplan · CTS · LEF/DEF"]
      P2["SPEF · IR drop · EM"]
    end
    subgraph SIGN["✅ Signoff & Fab"]
      direction TB
      F1["DRC · LVS · ECO"]
      F2["GDSII · Tape-out · MPW"]
    end
    SPEC --> VER --> SYN --> PD --> SIGN
    classDef rtl fill:#1d4ed8,stroke:#60a5fa,color:#fff
    classDef ver fill:#15803d,stroke:#4ade80,color:#fff
    classDef syn fill:#b45309,stroke:#fbbf24,color:#fff
    classDef pd fill:#6d28d9,stroke:#a78bfa,color:#fff
    classDef fab fill:#0e7490,stroke:#22d3ee,color:#fff
    class S1,S2 rtl
    class V1,V2 ver
    class Y1,Y2,Y3 syn
    class P1,P2 pd
    class F1,F2 fab
```

Cross-cutting terms (PDK, PVT, PPA, UPF, EDA) apply at every stage.

## 📖 A to Z

| Term | Meaning |
|:--|:--|
| **ASIC** | Application-Specific Integrated Circuit: a chip designed for one purpose |
| **ATPG** | Automatic Test Pattern Generation: creating patterns to detect manufacturing faults |
| **AXI / APB / AHB** | Arm AMBA on-chip bus protocols |
| **CDC** | Clock Domain Crossing: signals moving between unrelated clocks |
| **Chiplet** | A small die that combines with others in one package to form a larger system |
| **Clock gating / ICG** | Stopping the clock to idle logic to save dynamic power. An ICG (integrated clock-gating cell, latch + AND) does it without glitches |
| **CoWoS** | Chip-on-Wafer-on-Substrate: TSMC's 2.5D advanced-packaging technology |
| **CPPR / CRPR** | Clock Path Pessimism Removal: removing the fake variation on the clock path shared by launch and capture flops |
| **CTS** | Clock Tree Synthesis: building a balanced clock distribution network |
| **DFT** | Design for Test: logic added so a chip can be tested after fabrication |
| **DRC** | Design Rule Check: checking that layout geometry obeys foundry rules |
| **DV** | Design Verification: proving the RTL behaves according to spec |
| **ECO** | Engineering Change Order: a late, targeted fix to a netlist or layout |
| **EDA** | Electronic Design Automation: the software used to design chips |
| **EM** | Electromigration: metal wear-out from high current density |
| **FinFET** | 3D transistor with the gate wrapped around a vertical fin on three sides |
| **Formal verification** | Proving properties mathematically for all inputs instead of simulating chosen ones (equivalence checking, model checking) |
| **FPGA** | Field-Programmable Gate Array: reconfigurable hardware |
| **GAA** | Gate-All-Around: transistor with the gate surrounding stacked nanosheets on all sides |
| **GDSII / OASIS** | File formats for final chip layout sent to the foundry |
| **Gray code** | A binary encoding where consecutive values differ in one bit. Used for counters that cross clock domains |
| **HBM** | High Bandwidth Memory: stacked DRAM placed next to GPUs and accelerators on an interposer |
| **HDL** | Hardware Description Language (Verilog, SystemVerilog, VHDL) |
| **IP** | Intellectual Property: a reusable design block (e.g., a USB controller) |
| **IR Drop** | Voltage drop across the power grid due to resistance |
| **LDO** | Low-Dropout regulator: a linear regulator that works with a small input-to-output voltage difference |
| **LEF / DEF** | Library/Design Exchange Format: abstract cell views and placed/routed designs |
| **.lib (Liberty)** | Timing/power models of standard cells |
| **LVS** | Layout vs Schematic: checking layout connectivity matches the netlist |
| **MBIST** | Memory Built-In Self-Test |
| **Metastability** | A flop's output hovering between 0 and 1 after a setup/hold violation. Synchronizers make it rare, not impossible |
| **MMMC** | Multi-Mode Multi-Corner: analyzing all operating modes across PVT corners |
| **MPW / Shuttle** | Multi-Project Wafer: many designs share one fabrication run to cut cost |
| **Netlist** | A description of a circuit as cells and the wires connecting them |
| **OCV** | On-Chip Variation: delay differences across the die |
| **PDK** | Process Design Kit: the foundry's models, rules and libraries for a process |
| **PLL** | Phase-Locked Loop: generates a stable, multiplied clock from a reference |
| **PMIC** | Power Management IC: regulators, converters and power sequencing |
| **PPA** | Power, Performance, Area: the three metrics every design trades off |
| **PVT** | Process, Voltage, Temperature: the corners a design must work across |
| **RTL** | Register Transfer Level: describing hardware as registers and the logic between them |
| **Scan chain** | Flops linked into a shift register in test mode, so testers can load and read internal state |
| **SDC** | Synopsys Design Constraints: timing constraints format (clocks, delays, exceptions) |
| **Setup / Hold** | How long data must be stable before / after the clock edge for a flop to capture it reliably |
| **Skew** | Difference in clock arrival time between two flops |
| **Slack** | Required time minus arrival time. Negative slack means a timing violation |
| **SoC** | System on Chip: CPU, memory, peripherals and more on one die |
| **SPEF** | Standard Parasitic Exchange Format: extracted R/C parasitics |
| **STA** | Static Timing Analysis: checking timing without simulation vectors |
| **Standard cell** | A pre-designed, pre-characterized gate or flop from the library that synthesis and P&R place |
| **SVA** | SystemVerilog Assertions |
| **Tape-out** | Sending the final design to the foundry for manufacturing 🎉 |
| **Threshold voltage flavors (HVT/SVT/LVT)** | Same cell, different V<sub>th</sub>: LVT is faster and leakier, HVT slower and lower-leakage |
| **UCIe** | Universal Chiplet Interconnect Express: open die-to-die interconnect standard |
| **UPF** | Unified Power Format: describing power domains and low-power intent |
| **UVM** | Universal Verification Methodology: standard SystemVerilog verification framework |
| **WNS / TNS** | Worst / Total Negative Slack: key timing health metrics |

---

<div align="center">

🙌 Missing a term? [Contribute it!](../CONTRIBUTING.md)

[⬅️ Back to the Roadmap](../README.md)

</div>
