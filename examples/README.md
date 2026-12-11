<div align="center">

# 🧪 Hands-On Examples

**Small, commented designs with self-checking testbenches. Read them, run them, break them, fix them.** 🔧

[⬅️ Back to the Roadmap](../README.md)

</div>

---

## 📦 What's Here

| # | Example | Concepts | Stage |
|:--:|:--|:--|:--:|
| 01 | [🔢 Counter](#ex-01) | `always_ff`, reset, parameters, a self-checking testbench | [3](../README.md#stage-3) |
| 02 | [📡 UART TX + RX](#ex-02) | FSMs, baud timing, **2-FF synchronizer**, loopback test | [3](../README.md#stage-3) |
| 03 | [📦 Sync FIFO](#ex-03) | Pointer tricks, random testing, **formal proof** (SymbiYosys), **cocotb** (Python) | [3](../README.md#stage-3) · [4](../README.md#stage-4) |
| 04 | [🌊 Async FIFO](#ex-04) | **Clock domain crossing**, Gray code, two-clock testbench | [3](../README.md#stage-3) |
| 05 | [🏗️ ASIC Flow](#ex-05) | SDC constraints, LibreLane config: **RTL → GDSII** on SKY130 | [5](../README.md#stage-5) · [6](../README.md#stage-6) |

## 🚀 Quick Start

You need the open-source tools. The easiest way to get them is the **[OSS CAD Suite](https://github.com/YosysHQ/oss-cad-suite-build)**: one download with Icarus Verilog, Verilator, Yosys, SymbiYosys and cocotb, for Linux, macOS and Windows/WSL. The **[🐧 Setup Guide](../docs/setup-guide.md)** walks through the install.

```bash
cd examples
make              # lint + simulate + formal + synthesize everything
make sim-02-uart  # or run just one example (also: lint-02-uart)
make cocotb       # Python testbench for the sync FIFO
make clean
```

Each simulation prints a line starting with `PASS` or `FAIL` and writes a `.vcd` waveform to `examples/build/`. Open it with:

```bash
gtkwave build/uart.vcd    # or: surfer build/uart.vcd
```

### 🧱 How every testbench is built

All the SystemVerilog testbenches (and the cocotb one) follow the same pattern. Random stimulus drives the design and a simple reference model at the same time. A checker compares the two on every clock edge and counts mismatches. At the end the testbench prints one verdict line, so a script (or you) never has to read a waveform to know if it worked.

```mermaid
flowchart LR
    S["Stimulus<br/>(random inputs)"] --> D["DUT<br/>(the RTL)"]
    S --> M["Reference model<br/>(array, queue, counter)"]
    D --> C{"Checker /<br/>scoreboard"}
    M --> C
    C --> R["PASS / FAIL"]

    classDef stim fill:#1d4ed8,stroke:#60a5fa,color:#fff
    classDef dut fill:#b45309,stroke:#fbbf24,color:#fff
    classDef check fill:#15803d,stroke:#4ade80,color:#fff
    class S stim
    class D dut
    class M,C,R check
```

Two habits worth copying: inputs are driven on the **falling** edge and outputs are checked on the **rising** edge, so the testbench never races the design; and every test that could hang has a **timeout** that prints `FAIL`.

---

<a id="ex-01"></a>

## 🔢 01 Counter

**Teaches:** the basic shape of sequential RTL and of a self-checking testbench.

**Key idea:** `always_ff` with non-blocking assignments (`<=`) describes flip-flops. The testbench keeps its own `expected` value, updates it the same way the counter should, and compares after every edge. A 4-bit width makes the counter wrap around many times in 64 cycles, so the overflow case is tested for free.

**Files:** [`counter.sv`](01-counter/counter.sv) · [`tb_counter.sv`](01-counter/tb_counter.sv)

```bash
make sim-01-counter
```

> 🎯 **Challenge:** add a synchronous `load` input and an up/down control. Update the reference model in the testbench to match.

---

<a id="ex-02"></a>

## 📡 02 UART TX + RX

**Teaches:** finite state machines, bit timing from a clock divider, and synchronizing an asynchronous input.

**Key idea:** a UART frame is a start bit (0), 8 data bits LSB first, and a stop bit (1), each lasting `CLKS_PER_BIT` clock cycles. The receiver waits for the falling edge of the start bit, waits half a bit to land in the middle, then samples once per bit period. The `rx` pin comes from outside the chip, so it passes through a **2-flop synchronizer** before the FSM sees it.

<p align="center"><img src="../assets/figures/uart-frame.svg" alt="UART 8N1 frame: idle high, start bit low, eight data bits LSB first, stop bit high, with the receiver sampling in the middle of each bit" width="90%"/></p>
<p align="center"><sub><i>Figure: One 8N1 frame on the wire. The receiver samples each bit in its middle, where the value is most stable.</i></sub></p>

The transmitter FSM:

```mermaid
stateDiagram-v2
    [*] --> IDLE
    IDLE --> START: tx_start (line goes low)
    START --> DATA: one bit time
    DATA --> DATA: next bit (bit_idx 0 to 6)
    DATA --> STOP: bit 7 sent (line goes high)
    STOP --> IDLE: one bit time, pulse tx_done
```

The receiver FSM:

```mermaid
stateDiagram-v2
    [*] --> IDLE
    IDLE --> START: rx low (start bit edge)
    START --> IDLE: high again at mid-bit (glitch)
    START --> DATA: still low at mid-bit
    DATA --> DATA: sample a bit every bit time
    DATA --> STOP: 8th bit sampled
    STOP --> IDLE: rx high, pulse rx_valid
    STOP --> IDLE: rx low, pulse rx_error
```

The testbench connects `tx` straight to `rx` (a loopback), sends 32 random bytes and checks that every received byte matches what was sent, in order.

**Files:** [`uart_tx.sv`](02-uart/uart_tx.sv) · [`uart_rx.sv`](02-uart/uart_rx.sv) · [`tb_uart.sv`](02-uart/tb_uart.sv)

```bash
make sim-02-uart
gtkwave build/uart.vcd
```

> 🎯 **Challenge:** add an even-parity bit to both sides. Then make the testbench corrupt one bit on the wire and check that the receiver flags it.

---

<a id="ex-03"></a>

## 📦 03 Sync FIFO

**Teaches:** the classic FIFO pointer trick, random testing with coverage, a first formal proof, and a Python testbench.

**Key idea:** the read and write pointers are **one bit wider** than the memory address. If the pointers are equal, the FIFO is empty. If the address bits match but the extra top bit differs, the writer has gone around the buffer exactly once more than the reader, so the FIFO is full. No separate counter is needed to tell the two apart.

<p align="center"><img src="../assets/figures/sync-fifo-pointers.svg" alt="Sync FIFO pointers with an extra MSB: equal pointers mean empty, same address with different MSB means full" width="90%"/></p>
<p align="center"><sub><i>Figure: The extra MSB tells "empty" and "full" apart when both pointers point at the same slot.</i></sub></p>

This example is checked three ways, each a different verification style you will meet in industry:

| Method | File | What it gives you |
|:--|:--|:--|
| SystemVerilog testbench | [`tb_sync_fifo.sv`](03-sync-fifo/tb_sync_fifo.sv) | 2000 random cycles against a model, plus a check that full and empty were actually reached |
| Formal (SymbiYosys) | [`sync_fifo.sby`](03-sync-fifo/sync_fifo.sby), properties at the bottom of [`sync_fifo.sv`](03-sync-fifo/sync_fifo.sv) | A proof that the flag and count properties hold for **every** input sequence, plus cover traces showing full is reachable |
| cocotb (Python) | [`cocotb/test_sync_fifo.py`](03-sync-fifo/cocotb/test_sync_fifo.py) | The same random test in a few lines of Python, with a `deque` as the model |

```bash
make sim-03-sync-fifo   # SystemVerilog testbench
make formal             # proof + cover (look in 03-sync-fifo/sync_fifo_cover/ for the traces)
make cocotb             # Python testbench
```

> 🎯 **Challenge:** add `almost_full` / `almost_empty` flags with programmable thresholds, and write formal properties for them.

---

<a id="ex-04"></a>

## 🌊 04 Async FIFO

**Teaches:** clock domain crossing (CDC), the most common source of silicon bugs that simulation misses.

**Key idea:** the writer and reader run on unrelated clocks, so each side has to learn the other side's pointer through a 2-flop synchronizer. A binary counter can change many bits at once (`0111 → 1000`), and a synchronizer catching it mid-change could see any mix of old and new bits. So each pointer is converted to **Gray code**, which changes exactly one bit per increment: the synchronized value is always either the old pointer or the new one. `empty` is computed in the read domain, `full` in the write domain, and both are conservative: they may stay set a couple of cycles too long, but never clear too early. The design follows Cummings, *Simulation and Synthesis Techniques for Asynchronous FIFO Design* (SNUG 2002).

<p align="center"><img src="../assets/figures/async-fifo.svg" alt="Dual-clock FIFO block diagram: write-domain pointer logic, dual-port memory, read-domain pointer logic, and Gray-coded pointers crossing through 2-FF synchronizers" width="90%"/></p>
<p align="center"><sub><i>Figure: Only Gray-coded pointers cross between the domains, each through its own 2-flop synchronizer.</i></sub></p>

The testbench runs the write clock at 10 ns and the read clock at 17 ns, so the edges drift past each other and every phase relationship occurs. It pushes 500 random items through and checks that they come out complete and in order.

**Files:** [`async_fifo.sv`](04-async-fifo/async_fifo.sv) · [`tb_async_fifo.sv`](04-async-fifo/tb_async_fifo.sv)

```bash
make sim-04-async-fifo
```

> 🎯 **Challenge:** change the read clock period to 3 ns, then to 47 ns. Does it still pass? Why must `DEPTH` be a power of two?
>
> 🐛 **Bug hunt:** synchronize the *binary* pointer instead of the Gray pointer. Does the testbench catch it? (Hint: an RTL simulator has no metastability, so think about what the bug would do in real silicon, and why CDC lint tools exist.)

---

<a id="ex-05"></a>

## 🏗️ 05 ASIC Flow

**Teaches:** what it takes to turn RTL into a real chip layout, using the open-source SkyWater SKY130 PDK.

**Key idea:** the design is a tiny 8-bit PWM generator ([`src/pwm.sv`](05-asic-flow/src/pwm.sv)). The interesting files are the constraints: [`constraints.sdc`](05-asic-flow/constraints.sdc) tells the tools how fast the clock is and what the outside world looks like, and [`config.yaml`](05-asic-flow/config.yaml) tells LibreLane the die size and power grid. Every line in both is a design decision you can change.

```mermaid
flowchart LR
    RTL["RTL<br/>pwm.sv"] --> SYN["Synthesis<br/>(Yosys)"]
    SYN --> FP["Floorplan"]
    FP --> PDN["Power grid<br/>(PDN)"]
    PDN --> PL["Placement"]
    PL --> CTS["Clock tree<br/>(CTS)"]
    CTS --> RT["Routing"]
    RT --> SO["Signoff<br/>DRC · LVS · STA"]
    SO --> GDS["GDSII"]

    classDef src fill:#1e293b,stroke:#64748b,color:#f8fafc
    classDef step fill:#6d28d9,stroke:#a78bfa,color:#fff
    classDef out fill:#15803d,stroke:#4ade80,color:#fff
    class RTL src
    class SYN,FP,PDN,PL,CTS,RT,SO step
    class GDS out
```

LibreLane is not part of the `make` targets above (it needs Docker and a PDK download). Run it on its own:

```bash
python3 -m pip install librelane
cd examples/05-asic-flow
librelane --dockerized config.yaml     # needs Docker; downloads the SKY130 PDK on first run
```

The final layout is in `runs/<tag>/final/gds/pwm.gds`. Open it in **KLayout** and look at your chip! 🎉 The signoff timing reports are in the `runs/<tag>/NN-openroad-stapostpnr/` step folder.

> 🎯 **Challenge:** tighten `CLOCK_PERIOD` (and `create_clock` in the SDC) until timing fails. Read the STA report and find the critical path.

---

> [!NOTE]
> The examples use the subset of SystemVerilog supported by free tools (Icarus, Verilator, Yosys). Industry simulators support all of it, including UVM.

## 🙌 Contributing Examples

New examples are very welcome: an SPI master, an AXI-Lite slave, a RISC-V ALU, a UVM testbench... Please keep them:

1. **Small and well commented**: the comments should teach
2. **Self-checking**: the testbench prints a line starting with `PASS` or `FAIL`
3. **Wired into the Makefile**: add the folder to `EXAMPLES` in the [Makefile](Makefile)

---

<div align="center">

[⬅️ Back to the Roadmap](../README.md) • [🐧 Setup Guide](../docs/setup-guide.md) • [📋 Cheat Sheets](../docs/cheatsheets/)

</div>
