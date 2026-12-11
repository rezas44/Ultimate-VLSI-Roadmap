// =============================================================================
// async_fifo.sv: Asynchronous (dual-clock) FIFO, after Cummings (SNUG 2002)
// -----------------------------------------------------------------------------
// The classic CDC interview question, in ~80 lines. Key ideas:
//   1. Each side keeps a BINARY pointer (to address memory) and a GRAY pointer
//      (to send across the clock boundary).
//   2. Gray code changes ONE bit per increment, so a 2-FF synchronizer can only
//      ever see the old value or the new value, never a garbage mix.
//   3. empty is computed in the READ domain  (compare rgray vs synced wgray).
//      full  is computed in the WRITE domain (compare wgray vs synced rgray,
//      with the top two bits inverted: the Gray-code version of "lapped").
//   4. Both flags are pessimistic: they may stay asserted a few cycles too
//      long (synchronizer latency), but never assert too late. That's safe.
// DEPTH must be a power of two (>= 4).
// =============================================================================
module async_fifo #(
  parameter int WIDTH = 8,
  parameter int DEPTH = 16
) (
  // write clock domain
  input  logic             wclk,
  input  logic             wrst_n,
  input  logic             winc,
  input  logic [WIDTH-1:0] wdata,
  output logic             wfull,
  // read clock domain
  input  logic             rclk,
  input  logic             rrst_n,
  input  logic             rinc,
  output logic [WIDTH-1:0] rdata,
  output logic             rempty
);
  localparam int AW = $clog2(DEPTH);

  logic [WIDTH-1:0] mem [0:DEPTH-1];

  logic [AW:0] wbin, wgray, wbin_next, wgray_next;
  logic [AW:0] rbin, rgray, rbin_next, rgray_next;
  logic [AW:0] rgray_w1, rgray_w2;   // rgray synchronized into wclk
  logic [AW:0] wgray_r1, wgray_r2;   // wgray synchronized into rclk

  // ---- write domain ----------------------------------------------------------
  assign wbin_next  = wbin + {{AW{1'b0}}, (winc && !wfull)};
  assign wgray_next = (wbin_next >> 1) ^ wbin_next;          // binary -> Gray

  always_ff @(posedge wclk or negedge wrst_n) begin
    if (!wrst_n) begin
      wbin  <= '0;
      wgray <= '0;
      wfull <= 1'b0;
    end else begin
      wbin  <= wbin_next;
      wgray <= wgray_next;
      wfull <= (wgray_next == {~rgray_w2[AW:AW-1], rgray_w2[AW-2:0]});
    end
  end

  always_ff @(posedge wclk) begin
    if (winc && !wfull) mem[wbin[AW-1:0]] <= wdata;
  end

  // ---- read domain -----------------------------------------------------------
  assign rbin_next  = rbin + {{AW{1'b0}}, (rinc && !rempty)};
  assign rgray_next = (rbin_next >> 1) ^ rbin_next;

  always_ff @(posedge rclk or negedge rrst_n) begin
    if (!rrst_n) begin
      rbin   <= '0;
      rgray  <= '0;
      rempty <= 1'b1;
    end else begin
      rbin   <= rbin_next;
      rgray  <= rgray_next;
      rempty <= (rgray_next == wgray_r2);
    end
  end

  assign rdata = mem[rbin[AW-1:0]];

  // ---- 2-FF synchronizers ----------------------------------------------------
  always_ff @(posedge wclk or negedge wrst_n) begin
    if (!wrst_n) {rgray_w2, rgray_w1} <= '0;
    else         {rgray_w2, rgray_w1} <= {rgray_w1, rgray};
  end

  always_ff @(posedge rclk or negedge rrst_n) begin
    if (!rrst_n) {wgray_r2, wgray_r1} <= '0;
    else         {wgray_r2, wgray_r1} <= {wgray_r1, wgray};
  end
endmodule
