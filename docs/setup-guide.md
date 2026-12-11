<div align="center">

# 🐧 Setup Guide: Your Free Chip-Design Lab

**A working VLSI toolchain on your own laptop in about 30 minutes, at no cost.** 💸

[⬅️ Back to the Roadmap](../README.md)

</div>

---

## 🗺️ Choose Your Path

Don't install everything on day one. Start with what your current stage needs and add the heavier tools when you get there.

```mermaid
flowchart TD
    START{"💻 What are you running?"}
    START -->|"Windows 10/11"| WSL["🪟 Install WSL2 first"]
    START -->|"Linux"| NEED
    START -->|"macOS"| NEED
    START -->|"Shared or locked-down PC"| EDA(["🌐 EDA Playground in the browser"])
    WSL --> NEED{"🎯 What do you want to do?"}
    NEED -->|"RTL, simulation, FPGA, formal"| OSS(["📦 OSS CAD Suite"])
    NEED -->|"Analog, layout, full RTL to GDS"| IIC(["🐳 Docker: IIC-OSIC-TOOLS"])
    NEED -->|"Digital RTL to GDS only"| LL(["🐳 LibreLane, dockerized"])
    NEED -->|"SystemVerilog UVM with commercial simulators"| EDA

    classDef q fill:#b45309,stroke:#fbbf24,color:#fff
    classDef step fill:#1d4ed8,stroke:#60a5fa,color:#fff
    classDef tool fill:#15803d,stroke:#4ade80,color:#fff
    class START,NEED q
    class WSL step
    class OSS,IIC,LL,EDA tool
```

| Your machine | Recommended setup | Difficulty |
|:--|:--|:--:|
| 🐧 **Linux** (Ubuntu, Fedora, ...) | [OSS CAD Suite](#oss-cad-suite) (+ [Docker](#docker) for analog / ASIC) | 🟢 Easy |
| 🪟 **Windows 10/11** | [WSL2](#wsl) → then follow the Linux steps | 🟡 Medium |
| 🍎 **macOS, Apple Silicon** (M1 and later) | [OSS CAD Suite](#oss-cad-suite) (`darwin-arm64` build) + [Docker](#docker) | 🟢 Easy |
| 🍏 **macOS, Intel** | [Homebrew packages](#oss-cad-suite) + [Docker](#docker) (OSS CAD Suite no longer ships Intel Mac builds) | 🟡 Medium |
| 🌐 **No install at all** | [EDA Playground](https://www.edaplayground.com/) in the browser | 🟢 Easiest |

> [!TIP]
> 💻 **Hardware:** 8 GB RAM is enough for RTL and simulation. For full RTL → GDS flows, 16 GB and ~30 GB of free disk space make life easier.

---

<a id="wsl"></a>

## 🪟 Windows: Install WSL2 First

Almost every chip-design tool, open source or commercial, is Linux-first. WSL2 gives you a real Linux kernel inside Windows, and it's what I'd recommend over dual-booting for most students.

```powershell
# In PowerShell (as Administrator)
wsl --install -d Ubuntu
```

Reboot, open **Ubuntu** from the Start menu, create a user, and continue with the Linux steps below. 🎉

- Your Windows files are at `/mnt/c/Users/<you>/`, but keep projects inside the Linux home (`~/`), because it's *much* faster.
- Install **VS Code** on Windows with the **WSL** extension, then run `code .` from Ubuntu.
- GUI apps (GTKWave, KLayout) work out of the box through WSLg on Windows 11 and on up-to-date Windows 10 (22H2 with the Microsoft Store version of WSL).

---

<a id="oss-cad-suite"></a>

## 📦 OSS CAD Suite: The Digital Toolbox

One download, no compiling, nightly builds. Includes **Yosys, Icarus Verilog, Verilator, GTKWave, SymbiYosys, nextpnr, cocotb** and more.

1. Download the latest build for your OS from **[the releases page](https://github.com/YosysHQ/oss-cad-suite-build/releases/latest)** (`linux-x64`, `linux-arm64`, `darwin-arm64`, ...). On Windows, use `linux-x64` inside WSL2.
2. Extract and add it to your `PATH`:

```bash
mkdir -p ~/tools && cd ~/tools
tar xzf ~/Downloads/oss-cad-suite-linux-x64-*.tgz
echo 'source ~/tools/oss-cad-suite/environment' >> ~/.bashrc   # or add bin/ to PATH
source ~/.bashrc
```

3. Check that it works:

```bash
yosys -V && iverilog -V | head -1 && verilator --version
```

> [!NOTE]
> 🍎 On macOS, Gatekeeper blocks the quarantined binaries at first. Run `./activate` once inside the extracted `oss-cad-suite` folder, or clear the flag on the archive before extracting: `xattr -d com.apple.quarantine oss-cad-suite-darwin-arm64-*.tgz`.

**Prefer your package manager?** It works, but versions are often older:

```bash
sudo apt install iverilog verilator yosys gtkwave     # Ubuntu/Debian
sudo dnf install iverilog verilator yosys gtkwave     # Fedora
brew install icarus-verilog verilator yosys           # macOS (Homebrew), incl. Intel Macs
```

---

## ✅ Your First Simulation (2 minutes)

```bash
git clone https://github.com/rezas44/Ultimate-VLSI-Roadmap.git
cd Ultimate-VLSI-Roadmap/examples
make sim-01-counter
gtkwave build/counter.vcd
```

You should see `PASS: counter ...`. In GTKWave, drag `clk`, `en` and `count` into the wave window. 🌊

➡️ More in the **[examples folder](../examples/)**.

---

<a id="docker"></a>

## 🐳 Docker: Analog & Full ASIC Flows

Analog design and RTL → GDS need PDKs plus a dozen more tools that all have to agree on versions. Installing them by hand is a weekend of frustration; a Docker image gets you there in one pull.

### Option A: IIC-OSIC-TOOLS (everything, including analog) ⭐

[IIC-OSIC-TOOLS](https://github.com/iic-jku/IIC-OSIC-TOOLS) from JKU Linz packs **Xschem, ngspice, Magic, KLayout, Netgen, OpenROAD, LibreLane, Yosys, Verilator, cocotb...** and the **SKY130, GF180MCU and IHP SG13G2** PDKs into one image. You can use it through a browser (VNC) or a local X server.

```bash
git clone --depth 1 https://github.com/iic-jku/IIC-OSIC-TOOLS.git
cd IIC-OSIC-TOOLS
./start_vnc.sh        # then open the URL it prints (default: http://localhost, password abc123)
```

See their README for options (`start_x.sh`, `start_shell.sh`, Windows/macOS notes).

### Option B: LibreLane only (digital RTL → GDS)

```bash
python3 -m pip install librelane
librelane --dockerized --smoke-test      # pulls the image + PDK, runs a test design
```

Then try **[examples/05-asic-flow](../examples/05-asic-flow/)**. LibreLane also supports [Nix](https://librelane.readthedocs.io) for a native, reproducible install.

---

## 🧑‍💻 Editor Setup (VS Code)

| Extension | What it gives you |
|:--|:--|
| **Verilog-HDL/SystemVerilog/Bluespec SystemVerilog** (mshr-h) | Syntax, linting via Verilator/Icarus, ctags navigation |
| **TerosHDL** | Schematic & FSM viewers, documentation generation, linting |
| **Surfer** | Waveform viewer inside VS Code |
| **WSL / Remote - SSH** | Edit files on WSL or a remote Linux server |
| **Python** | For cocotb and scripting |

> [!TIP]
> 🧹 Turn on **Verilator linting** in the Verilog extension settings. It flags width mismatches, latches, and undriven signals *as you type*.

---

## 🏫 Using Commercial Tools

Cadence, Synopsys, and Siemens tools need licenses that individuals usually can't buy:

- 🎓 **Your university lab:** many universities (including in Bangladesh 🇧🇩) have Cadence/Synopsys teaching licenses. Ask your department; students often don't know the licenses exist until final year.
- 🌐 **[EDA Playground](https://www.edaplayground.com/):** free browser access to commercial simulators for SystemVerilog/UVM (with a free account).
- 🏢 **FPGA vendor tools:** AMD Vivado (Standard edition) and Altera Quartus Prime Lite are free and run on Linux and Windows.

---

## 🆘 Troubleshooting

<details><summary><b><code>command not found: iverilog</code></b></summary>

The suite isn't on your `PATH`. Run `source ~/tools/oss-cad-suite/environment` and check your `~/.bashrc`.
</details>

<details><summary><b>GTKWave window doesn't open on WSL</b></summary>

Run `wsl --update` in PowerShell, then `wsl --shutdown` and reopen Ubuntu. WSLg needs Windows 11 or Windows 10 22H2. On anything older, install an X server such as VcXsrv and set `DISPLAY`, though Windows 10 no longer gets security updates, so upgrading is the better fix.
</details>

<details><summary><b>Docker: <code>permission denied</code></b></summary>

Add yourself to the docker group: `sudo usermod -aG docker $USER`, then log out and back in.
</details>

<details><summary><b>LibreLane run fails on a tiny design</b></summary>

Very small designs can make the die too small for the power grid. Use `FP_SIZING: absolute` with a fixed `DIE_AREA`, as in [examples/05-asic-flow](../examples/05-asic-flow/config.yaml).
</details>

---

<div align="center">

[⬅️ Back to the Roadmap](../README.md) • [🧪 Examples](../examples/) • [📋 Cheat Sheets](cheatsheets/)

</div>
