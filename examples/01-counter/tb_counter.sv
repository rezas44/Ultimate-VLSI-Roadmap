// =============================================================================
// tb_counter.sv: Self-checking testbench for counter.sv
// -----------------------------------------------------------------------------
// A reference model ("expected") is updated alongside the DUT and compared
// every cycle. Random enable exercises both paths. Ends with PASS or FAIL.
// =============================================================================
`timescale 1ns/1ps
module tb_counter;
  localparam int WIDTH  = 4;    // small, so we see wrap-around quickly
  localparam int CYCLES = 64;   // several wraps of a 4-bit counter

  logic             clk = 1'b0;
  logic             rst_n = 1'b0;
  logic             en = 1'b0;
  logic [WIDTH-1:0] count;
  logic [WIDTH-1:0] expected = '0;
  int               errors = 0;

  counter #(.WIDTH(WIDTH)) dut (
    .clk  (clk),
    .rst_n(rst_n),
    .en   (en),
    .count(count)
  );

  always #5 clk = ~clk;   // 100 MHz

  initial begin
    $dumpfile("counter.vcd");
    $dumpvars(0, tb_counter);

    repeat (2) @(posedge clk);
    @(negedge clk) rst_n = 1'b1;

    for (int i = 0; i < CYCLES; i++) begin
      @(negedge clk) en = $random;   // drive inputs away from the active edge
      @(posedge clk) #1;             // check just after the edge, once outputs settle
      if (en) expected = expected + 1'b1;
      if (count !== expected) begin
        errors++;
        $display("[%0t] ERROR: count=%0d expected=%0d", $time, count, expected);
      end
    end

    if (errors == 0) $display("PASS: counter (%0d cycles checked)", CYCLES);
    else             $display("FAIL: counter (%0d errors)", errors);
    $finish;
  end
endmodule
