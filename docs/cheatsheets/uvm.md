# 🏛️ UVM Cheat Sheet

[⬅️ Back to the Roadmap](../../README.md#stage-4) · [📋 All Cheat Sheets](README.md)

---

## 🏗️ Testbench Architecture

```mermaid
flowchart TB
    subgraph TEST["uvm_test"]
      subgraph ENV["uvm_env"]
        subgraph AGT["uvm_agent (active)"]
          SQR["uvm_sequencer"] --> DRV["uvm_driver"]
          MON["uvm_monitor"]
        end
        SB["uvm_scoreboard"]
        COV["coverage collector"]
      end
      SEQ[["uvm_sequence"]] -.-> SQR
    end
    DRV --> VIF(("virtual interface")) --> DUT["🔲 DUT"]
    DUT --> VIF --> MON
    MON -- "analysis port" --> SB
    MON -- "analysis port" --> COV

    classDef stim fill:#1d4ed8,stroke:#60a5fa,color:#fff
    classDef dut fill:#b45309,stroke:#fbbf24,color:#fff
    classDef check fill:#15803d,stroke:#4ade80,color:#fff
    classDef link fill:#1e293b,stroke:#64748b,color:#f8fafc
    class SEQ,SQR,DRV stim
    class DUT dut
    class MON,SB,COV check
    class VIF link
```

## 🧩 Component Cheat Table

| Class | Role | Extends |
|:--|:--|:--|
| **Transaction** | One unit of stimulus (e.g., a bus write) | `uvm_sequence_item` |
| **Sequence** | Generates a stream of transactions | `uvm_sequence #(T)` |
| **Sequencer** | Arbitrates sequences, feeds the driver | `uvm_sequencer #(T)` |
| **Driver** | Converts transactions → pin wiggles | `uvm_driver #(T)` |
| **Monitor** | Converts pin wiggles → transactions | `uvm_monitor` |
| **Agent** | Bundles sequencer + driver + monitor | `uvm_agent` |
| **Scoreboard** | Checks DUT output vs expected | `uvm_scoreboard` |
| **Env** | Bundles agents + scoreboards | `uvm_env` |
| **Test** | Configures env, picks sequences | `uvm_test` |

## ⏳ Phases

| Phase | Type | Order | Use it to |
|:--|:--|:--:|:--|
| `build_phase` | function | ⬇️ top-down | Create children (`type_id::create`), get config |
| `connect_phase` | function | ⬆️ bottom-up | Connect TLM ports |
| `end_of_elaboration_phase` | function | ⬆️ | Print topology, final checks |
| `start_of_simulation_phase` | function | ⬆️ | Set verbosity, banners |
| `run_phase` | **task** | ⚡ all components in parallel | Drive, monitor, run sequences (consumes time) |
| `reset` → `configure` → `main` → `shutdown` (each with `pre_`/`post_`) | **task** | ⚡ in parallel with `run_phase` | Optional run-time sub-phases; most teams use only `run_phase` |
| `extract` / `check` / `report` / `final` | function | ⬆️ | Collect results, final checks, print summary |

Build must be top-down: a parent has to exist and set config before its children are created. Everything after build only needs the tree to exist, so it runs bottom-up. Only the task phases consume simulation time.

## ✍️ Boilerplate

```systemverilog
// ---- Transaction ----------------------------------------------------------
class bus_item extends uvm_sequence_item;
  rand bit [7:0]  addr;
  rand bit [31:0] data;
  rand bit        write;
  `uvm_object_utils_begin(bus_item)
    `uvm_field_int(addr,  UVM_ALL_ON)
    `uvm_field_int(data,  UVM_ALL_ON)
    `uvm_field_int(write, UVM_ALL_ON)
  `uvm_object_utils_end
  function new(string name = "bus_item"); super.new(name); endfunction
endclass

// ---- Sequence -------------------------------------------------------------
class write_seq extends uvm_sequence #(bus_item);
  `uvm_object_utils(write_seq)
  function new(string name = "write_seq"); super.new(name); endfunction
  task body();
    repeat (10) begin
      req = bus_item::type_id::create("req");
      start_item(req);
      if (!req.randomize() with { write == 1; }) `uvm_error("RAND", "failed")
      finish_item(req);
    end
  endtask
endclass

// ---- Driver ---------------------------------------------------------------
class bus_driver extends uvm_driver #(bus_item);
  `uvm_component_utils(bus_driver)
  virtual bus_if vif;
  function new(string name, uvm_component parent); super.new(name, parent); endfunction
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(virtual bus_if)::get(this, "", "vif", vif))
      `uvm_fatal("NOVIF", "virtual interface not set")
  endfunction
  task run_phase(uvm_phase phase);
    forever begin
      seq_item_port.get_next_item(req);   // blocks until a sequence calls finish_item
      // ... drive req onto vif, e.g. @(posedge vif.clk) vif.addr <= req.addr; ...
      seq_item_port.item_done();          // unblocks finish_item in the sequence
    end
  endtask
endclass

// ---- Test: start a sequence with objections --------------------------------
class write_test extends uvm_test;
  `uvm_component_utils(write_test)
  bus_env env;
  function new(string name, uvm_component parent); super.new(name, parent); endfunction
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    env = bus_env::type_id::create("env", this);
  endfunction
  task run_phase(uvm_phase phase);
    write_seq seq = write_seq::type_id::create("seq");
    phase.raise_objection(this);       // without this, run_phase ends at time 0
    seq.start(env.agent.sequencer);
    phase.drop_objection(this);
  endtask
endclass
```

## 🔄 Sequence ↔ Driver Handshake

```mermaid
sequenceDiagram
    autonumber
    participant SEQ as sequence (body)
    participant SQR as sequencer
    participant DRV as driver (run_phase)
    participant VIF as virtual interface
    DRV->>SQR: get_next_item(req) (blocks)
    SEQ->>SQR: start_item(req) (wait for arbitration grant)
    SQR-->>SEQ: granted
    Note over SEQ: randomize req here (late randomization)
    SEQ->>SQR: finish_item(req) (blocks)
    SQR-->>DRV: req handed over
    DRV->>VIF: drive pins over one or more clocks
    DRV->>SQR: item_done()
    SQR-->>SEQ: finish_item returns, next item
```

Forgetting `item_done()` hangs the sequence forever. Calling `get_next_item()` twice without `item_done()` in between is reported as an error. If the sequence needs a response, the driver calls `item_done(rsp)` or `put_response(rsp)` and the sequence calls `get_response(rsp)`.

## 🔑 Must-Know Mechanisms

| Mechanism | Snippet | Why |
|:--|:--|:--|
| **Factory create** | `drv = bus_driver::type_id::create("drv", this);` | Enables overrides |
| **Factory override** | `bus_driver::type_id::set_type_override(err_driver::get_type());` | Swap components per test, no env edits |
| **Config DB set** | `uvm_config_db#(virtual bus_if)::set(null, "uvm_test_top.env.agent*", "vif", bus_if_inst);` | Pass handles/config down the hierarchy (scope it; `"*"` works but hides typos) |
| **Analysis port** | `ap = new("ap", this);` in build, `ap.write(item);` in run | Monitor broadcasts to 0..N subscribers, non-blocking |
| **Analysis imp** | `` `uvm_analysis_imp_decl(_exp) `` + `write_exp()` | Scoreboard with more than one input |
| **Objections** | `phase.raise_objection(this); ... phase.drop_objection(this);` | `run_phase` ends when the count returns to 0. Raise in the test, not in every driver |
| **Reporting** | `` `uvm_info("ID", "msg", UVM_MEDIUM) `` | Verbosity-controlled messages |
| **RAL** | `regmodel.ctrl.write(status, 32'h1);` then `regmodel.ctrl.mirror(status, UVM_CHECK);` | Register-level access, mirroring and checking |

## 🏃 Running

```bash
# Run a specific test with a chosen verbosity and seed
./simv +UVM_TESTNAME=write_test +UVM_VERBOSITY=UVM_HIGH +ntb_random_seed=42      # VCS
vsim -c top +UVM_TESTNAME=write_test +UVM_VERBOSITY=UVM_HIGH -sv_seed 42         # Questa
xrun -uvm top.sv +UVM_TESTNAME=write_test +UVM_VERBOSITY=UVM_HIGH -svseed 42     # Xcelium
```

> [!TIP]
> 🌐 No license? Run UVM on commercial simulators for free at **[EDA Playground](https://www.edaplayground.com/)**. Prefer Python? Try **[cocotb](https://www.cocotb.org/)**, see [examples/03-sync-fifo/cocotb](../../examples/03-sync-fifo/cocotb/).

---

📚 **Go deeper:** *The UVM Primer* (Salemi) · [Verification Academy UVM Cookbook](https://verificationacademy.com/cookbook/uvm-universal-verification-methodology/) · [ChipVerify UVM](https://www.chipverify.com/)

<div align="center">

[⬅️ Back to the Roadmap](../../README.md#stage-4) · [📋 All Cheat Sheets](README.md)

</div>
