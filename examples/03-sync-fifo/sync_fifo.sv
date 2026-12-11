// =============================================================================
// sync_fifo.sv: Synchronous FIFO (single clock), first-word fall-through
// -----------------------------------------------------------------------------
// Trick: the read/write pointers are ONE BIT WIDER than the address.
//   * Same pointer value                -> empty
//   * Same address, different MSB      -> full (writer has lapped the reader)
// DEPTH must be a power of two (>= 2).
//
// rd_data always shows the oldest entry ("show-ahead"): assert rd_en to pop it.
// Writes when full and reads when empty are ignored.
//
// Run `sby -f sync_fifo.sby` to formally prove the properties at the bottom.
// =============================================================================
module sync_fifo #(
  parameter int WIDTH = 8,
  parameter int DEPTH = 16
) (
  input  logic                   clk,
  input  logic                   rst_n,
  // write side
  input  logic                   wr_en,
  input  logic [WIDTH-1:0]       wr_data,
  output logic                   full,
  // read side
  input  logic                   rd_en,
  output logic [WIDTH-1:0]       rd_data,
  output logic                   empty,
  // status
  output logic [$clog2(DEPTH):0] count
);
  localparam int AW = $clog2(DEPTH);

  logic [WIDTH-1:0] mem [0:DEPTH-1];
  logic [AW:0]      wr_ptr, rd_ptr;
  logic             do_wr, do_rd;

  assign do_wr = wr_en && !full;
  assign do_rd = rd_en && !empty;

  // storage (no reset needed: contents are only valid between the pointers)
  always_ff @(posedge clk) begin
    if (do_wr) mem[wr_ptr[AW-1:0]] <= wr_data;
  end

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      wr_ptr <= '0;
      rd_ptr <= '0;
    end else begin
      if (do_wr) wr_ptr <= wr_ptr + 1'b1;
      if (do_rd) rd_ptr <= rd_ptr + 1'b1;
    end
  end

  assign rd_data = mem[rd_ptr[AW-1:0]];
  assign empty   = (wr_ptr == rd_ptr);
  assign full    = (wr_ptr[AW] != rd_ptr[AW]) && (wr_ptr[AW-1:0] == rd_ptr[AW-1:0]);
  assign count   = wr_ptr - rd_ptr;

`ifdef FORMAL
  // ---------------------------------------------------------------------------
  // Formal properties (checked by SymbiYosys, ignored by normal simulation)
  // ---------------------------------------------------------------------------
  // The prover tries every possible input sequence, not just random ones.
  // "count <= DEPTH" also makes the proof inductive: it rules out the
  // impossible pointer pairs (e.g. wr_ptr - rd_ptr = DEPTH+1) that k-induction
  // would otherwise be free to start from. The async reset is handled by
  // SymbiYosys's default async2sync conversion.
  logic f_past_valid = 1'b0;
  always @(posedge clk) f_past_valid <= 1'b1;

  // start in reset
  always @(*) if (!f_past_valid) assume (!rst_n);

  always @(*) begin
    assert (count <= DEPTH);                 // never holds more than DEPTH
    assert (!(full && empty));               // can't be both
    assert (full  == (count == DEPTH));
    assert (empty == (count == 0));
  end

  always @(posedge clk) begin
    if (f_past_valid && $past(rst_n) && rst_n) begin
      // count moves by exactly the net number of accepted operations
      if ($past(do_wr) && !$past(do_rd)) assert (count == $past(count) + 1'b1);
      if (!$past(do_wr) && $past(do_rd)) assert (count == $past(count) - 1'b1);
      if ($past(do_wr) == $past(do_rd))  assert (count == $past(count));
    end
  end

  // show that interesting states are reachable
  always @(posedge clk) if (rst_n) begin
    cover (full);
    cover (f_past_valid && $past(full) && !full);   // pop from a full FIFO
  end
`endif
endmodule
