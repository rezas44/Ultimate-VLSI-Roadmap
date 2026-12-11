# 💻 Verilog / SystemVerilog Cheat Sheet

[⬅️ Back to the Roadmap](../../README.md#stage-3) · [📋 All Cheat Sheets](README.md)

---

## 🧱 Module Skeleton

```systemverilog
module my_block #(
  parameter int WIDTH = 8
) (
  input  logic             clk,
  input  logic             rst_n,     // active-low reset
  input  logic [WIDTH-1:0] din,
  output logic [WIDTH-1:0] dout
);
  // declarations, logic, instances...
endmodule
```

## 🔢 Data Types & Literals

| Syntax | Meaning |
|:--|:--|
| `logic [7:0] a;` | 4-state (0, 1, X, Z) 8-bit vector: use for RTL |
| `bit [7:0] b;` | 2-state (0, 1): faster, for testbenches |
| `int`, `byte`, `shortint`, `longint` | 2-state signed integers (32/8/16/64-bit) |
| `8'hFF`, `4'b1010`, `12'd100` | Sized literals: width ' base value |
| `'0`, `'1`, `'x`, `'z` | Fill every bit with 0 / 1 / X / Z (any width) |
| `{a, b}` / `{4{a}}` | Concatenate / replicate |
| `logic [7:0] mem [0:255];` | Memory: 256 words × 8 bits (packed dims before the name, unpacked after) |
| `8'(x)`, `signed'(x)` | Cast to 8 bits / to signed |
| `typedef enum logic [1:0] {IDLE, RUN, DONE} state_t;` | Named FSM states |
| `typedef struct packed { logic [3:0] id; logic [7:0] data; } pkt_t;` | Packed struct |

## ⚙️ Procedural Blocks

```systemverilog
// Sequential: flip-flops. Always use non-blocking (<=)
always_ff @(posedge clk or negedge rst_n) begin
  if (!rst_n) q <= '0;
  else        q <= d;
end

// Combinational: always use blocking (=) and assign every output in every path
always_comb begin
  y = '0;                  // default: prevents latches
  case (sel)
    2'd0: y = a;
    2'd1: y = b;
    default: y = c;
  endcase
end

// Continuous assignment
assign sum = a + b;
```

> [!WARNING]
> 🚨 **Golden rules:** `<=` in `always_ff`, `=` in `always_comb`. Never assign the same variable from two blocks. A missing `else`/`default` in combinational logic infers a **latch**.

## 🔁 FSM Template (two-process)

```mermaid
stateDiagram-v2
    direction LR
    [*] --> IDLE: rst_n = 0
    IDLE --> IDLE: !start
    IDLE --> LOAD: start
    LOAD --> RUN
    RUN --> RUN: !done
    RUN --> IDLE: done
```

```systemverilog
typedef enum logic [1:0] {IDLE, LOAD, RUN} state_t;
state_t state, next_state;

always_ff @(posedge clk or negedge rst_n)
  if (!rst_n) state <= IDLE;
  else        state <= next_state;

always_comb begin
  next_state = state;                // default: stay (no latch)
  busy       = 1'b0;                 // default every output too
  case (state)
    IDLE:    if (start) next_state = LOAD;
    LOAD:    begin busy = 1'b1; next_state = RUN; end
    RUN:     begin busy = 1'b1; if (done) next_state = IDLE; end
    default: next_state = IDLE;      // 2'b11 is unused: recover, don't hang
  endcase
end
```

`busy` here is a Moore output (depends only on `state`). If an output must be glitch-free at a module boundary, register it.

## 🧬 Generate & Parameters

```systemverilog
genvar i;
generate
  for (i = 0; i < N; i++) begin : g_stage
    dff u_dff (.clk(clk), .d(chain[i]), .q(chain[i+1]));
  end
endgenerate

localparam int AW = $clog2(DEPTH);     // address width from depth
my_block #(.WIDTH(16)) u_blk (.*);     // .* connects ports to same-named signals
```

## 🧪 Testbench Essentials

```systemverilog
`timescale 1ns/1ps
module tb;
  logic       clk = 0, rst_n;
  logic [7:0] din, dout;
  always #5 clk = ~clk;                // 10 ns period = 100 MHz

  my_block #(.WIDTH(8)) dut (.*);      // .* works because names match the ports

  initial begin
    $dumpfile("tb.vcd"); $dumpvars(0, tb);
    rst_n = 0; repeat (3) @(posedge clk); rst_n = 1;
    @(negedge clk) din = 8'hA5;        // drive away from the active edge: no race
    @(posedge clk) #1;                 // check just after the active edge
    if (dout !== 8'hA5) $error("mismatch: %h", dout);
    $finish;
  end
endmodule
```

| Task | Use |
|:--|:--|
| `$display("%0d %h %b", a, b, c)` | Print (decimal, hex, binary) |
| `$monitor(...)` | Print on every change |
| `$time`, `$realtime` | Current time, in the module's timescale units (integer / real) |
| `$urandom`, `$urandom_range(max, min)` | Random numbers (seeded per thread, prefer over `$random`) |
| `$error`, `$fatal(1, ...)` | Report failure (`$fatal` also ends the simulation) |
| `===`, `!==` | Compare *including* X/Z (use in testbenches!) |

## 🎲 OOP & Randomization (verification)

```systemverilog
class packet;
  rand bit [7:0] addr;
  rand bit [7:0] data;
  constraint c_addr { addr inside {[8'h10:8'h1F]}; }
  constraint c_dist { data dist { 0 := 10, [1:254] :/ 80, 255 := 10 }; }
endclass

initial begin
  packet p = new();
  repeat (5) begin
    if (!p.randomize() with { data != 0; }) $fatal(1, "randomize failed");
    $display("addr=%h data=%h", p.addr, p.data);
  end
end
```

`:=` gives the weight to *each* value in the range, `:/` splits the weight *across* the range. Above, 0 and 255 each get 10, and 1–254 share 80.

## ✅ Assertions (SVA)

```systemverilog
// After req rises, ack must arrive within 1–3 cycles
a_req_ack: assert property (@(posedge clk) disable iff (!rst_n)
                            $rose(req) |-> ##[1:3] ack);

// Valid/ready: once valid is up and not accepted, valid and data must hold
a_stable: assert property (@(posedge clk) disable iff (!rst_n)
                           valid && !ready |=> valid && $stable(data));

c_full: cover property (@(posedge clk) full);
```

| Operator | Meaning |
|:--|:--|
| `\|->` / `\|=>` | Implication: consequent starts in the same cycle / the next cycle (`a \|=> b` ≡ `a \|-> ##1 b`) |
| `##N`, `##[a:b]`, `##[1:$]` | Delay N cycles / a to b cycles / eventually |
| `[*N]`, `[*a:b]` | Consecutive repetition (`a[*3]` = a, a, a) |
| `[->N]`, `[=N]` | Goto / non-consecutive repetition: the Nth occurrence, not necessarily back-to-back |
| `a throughout s` | `a` must stay true for the whole sequence `s` |
| `$rose`, `$fell`, `$stable`, `$past(x, N)` | Sampled edge / history functions (they see values from the *previous* clock tick) |

If the antecedent is false, the property passes vacuously. That is why every assertion should have a `cover property` on its antecedent: an assertion that never triggers proves nothing.

## 📊 Functional Coverage

```systemverilog
covergroup cg @(posedge clk);
  cp_op:   coverpoint op   { bins rd = {0}; bins wr = {1}; }
  cp_addr: coverpoint addr { bins low = {[0:127]}; bins high = {[128:255]}; }
  x_op_addr: cross cp_op, cp_addr;
endgroup
cg cg_inst = new();
```

## 🪤 Common Pitfalls

> [!CAUTION]
> These compile cleanly and still burn days in the lab.
>
> - **Incomplete sensitivity / latches:** `always @(a)` that reads `b` simulates wrong. Use `always_comb`; give every output a default.
> - **Blocking in clocked blocks:** `q1 = d; q2 = q1;` in `always_ff` collapses a 2-stage shift register into one stage in synthesis and creates races in simulation.
> - **Width truncation:** `logic [7:0] s = a + b;` drops the carry. Size the result `[8:0]`, and read lint warnings about width.
> - **Signed/unsigned mix:** one unsigned operand makes the whole expression unsigned, so `-1 < 8'd5` can be false. Cast with `signed'()`.
> - **`==` with X:** `if (dout == 8'hA5)` is false-ish when `dout` is X and the `else` runs silently. Use `!==`/`===` in checks.
> - **Reset mismatch:** async reset in the sensitivity list but tested as `if (rst_n)` (wrong polarity), or a flop with no reset feeding control logic.
> - **`unique`/`priority case` as a shortcut:** they tell synthesis "other values can't happen". If they can, gates and simulation differ. Prefer a real `default`.
> - **Testbench races:** driving inputs on the same `posedge` the DUT samples. Drive on `negedge` or use a clocking block.
> - **Multi-bit signals crossing clocks bit by bit:** each bit resolves at a different cycle. Use a FIFO, handshake or Gray code.

---

📚 **Go deeper:** Sutherland's *RTL Modeling with SystemVerilog* · Spear's *SystemVerilog for Verification* · [ChipVerify](https://www.chipverify.com/)

<div align="center">

[⬅️ Back to the Roadmap](../../README.md#stage-3) · [📋 All Cheat Sheets](README.md)

</div>
