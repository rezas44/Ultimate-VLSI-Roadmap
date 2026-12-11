// =============================================================================
// tb_async_fifo.sv: Two unrelated clocks, random traffic, ordered scoreboard
// -----------------------------------------------------------------------------
// wclk = 100 MHz, rclk ~ 58.8 MHz (17 ns): their edges drift against each
// other, so every phase relationship eventually happens.
// =============================================================================
`timescale 1ns/1ps
module tb_async_fifo;
  localparam int WIDTH   = 8;
  localparam int DEPTH   = 8;
  localparam int N_ITEMS = 500;

  logic             wclk = 1'b0, rclk = 1'b0;
  logic             wrst_n = 1'b0, rrst_n = 1'b0;
  logic             winc = 1'b0, rinc = 1'b0;
  logic [WIDTH-1:0] wdata = '0;
  logic [WIDTH-1:0] rdata;
  logic             wfull, rempty;

  logic [WIDTH-1:0] model [0:N_ITEMS-1];
  int n_written = 0, n_read = 0, errors = 0;
  int saw_full = 0;

  async_fifo #(.WIDTH(WIDTH), .DEPTH(DEPTH)) dut (
    .wclk(wclk), .wrst_n(wrst_n), .winc(winc), .wdata(wdata), .wfull(wfull),
    .rclk(rclk), .rrst_n(rrst_n), .rinc(rinc), .rdata(rdata), .rempty(rempty)
  );

  always #5   wclk = ~wclk;
  always #8.5 rclk = ~rclk;

  // ---- write side: drive at negedge, record accepted writes at posedge -------
  always @(posedge wclk) if (wrst_n) begin
    if (wfull) saw_full++;
    if (winc && !wfull) begin
      model[n_written] = wdata;
      n_written++;
    end
  end

  always @(negedge wclk) if (wrst_n) begin
    winc  = (n_written < N_ITEMS) && ({$random} % 3 != 0);
    wdata = $random;
  end

  // ---- read side: drive at negedge, check every accepted read at posedge ----
  always @(posedge rclk) if (rrst_n) begin
    if (rinc && !rempty) begin
      if (rdata !== model[n_read]) begin
        errors++;
        $display("[%0t] ERROR: item %0d got 0x%02h expected 0x%02h",
                 $time, n_read, rdata, model[n_read]);
      end
      n_read++;
    end
  end

  always @(negedge rclk) if (rrst_n) rinc = {$random} % 2;

  // ---- control -------------------------------------------------------------
  initial begin
    $dumpfile("async_fifo.vcd");
    $dumpvars(0, tb_async_fifo);

    // Release both resets at t=42 ns, deliberately between clock edges, so
    // the release never races with a flop or with the negedge drivers below.
    // (On silicon each domain gets its own reset synchronizer instead.)
    #42 wrst_n = 1'b1; rrst_n = 1'b1;

    wait (n_read == N_ITEMS);
    #100;

    if (saw_full == 0) begin errors++; $display("ERROR: never saw full"); end
    if (errors == 0) $display("PASS: async_fifo (%0d items across clock domains)", n_read);
    else             $display("FAIL: async_fifo (%0d errors)", errors);
    $finish;
  end

  initial begin
    #2_000_000;
    $display("FAIL: async_fifo timeout (written=%0d read=%0d)", n_written, n_read);
    $finish;
  end
endmodule
