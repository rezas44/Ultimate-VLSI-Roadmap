// =============================================================================
// tb_uart.sv: Loopback test: uart_tx.tx -> uart_rx.rx
// -----------------------------------------------------------------------------
// Sends NUM_BYTES random bytes and checks every received byte, in order,
// against what was sent (a tiny "scoreboard"). TX and RX share one clock here,
// so the baud rates match exactly; a real link has some ppm of mismatch.
// =============================================================================
`timescale 1ns/1ps
module tb_uart;
  localparam int CLKS_PER_BIT = 16;
  localparam int NUM_BYTES    = 32;

  logic       clk = 1'b0;
  logic       rst_n = 1'b0;
  logic       tx_start = 1'b0;
  logic [7:0] tx_data = '0;
  logic       serial;              // the single wire between TX and RX
  logic       tx_busy, tx_done;
  logic [7:0] rx_data;
  logic       rx_valid, rx_error;

  logic [7:0] sent [0:NUM_BYTES-1];
  int         rx_count = 0;
  int         errors   = 0;

  uart_tx #(.CLKS_PER_BIT(CLKS_PER_BIT)) u_tx (
    .clk(clk), .rst_n(rst_n), .tx_start(tx_start), .tx_data(tx_data),
    .tx(serial), .tx_busy(tx_busy), .tx_done(tx_done)
  );

  uart_rx #(.CLKS_PER_BIT(CLKS_PER_BIT)) u_rx (
    .clk(clk), .rst_n(rst_n), .rx(serial),
    .rx_data(rx_data), .rx_valid(rx_valid), .rx_error(rx_error)
  );

  always #5 clk = ~clk;

  // ---- monitor + scoreboard -----------------------------------------------
  // Sampling at posedge sees the values from *before* this edge's updates
  // (the DUT uses non-blocking assignments), so a one-cycle rx_valid pulse
  // is seen exactly once.
  always @(posedge clk) begin
    if (rx_error) begin
      errors++;
      $display("[%0t] ERROR: framing error", $time);
    end
    if (rx_valid) begin
      if (rx_data !== sent[rx_count]) begin
        errors++;
        $display("[%0t] ERROR: byte %0d got 0x%02h expected 0x%02h",
                 $time, rx_count, rx_data, sent[rx_count]);
      end
      rx_count++;
    end
  end

  // ---- stimulus -------------------------------------------------------------
  initial begin
    $dumpfile("uart.vcd");
    $dumpvars(0, tb_uart);

    repeat (3) @(posedge clk);
    @(negedge clk) rst_n = 1'b1;

    for (int i = 0; i < NUM_BYTES; i++) begin
      sent[i] = $random;
      @(negedge clk);
      tx_data  = sent[i];
      tx_start = 1'b1;
      @(negedge clk);
      tx_start = 1'b0;
      @(posedge tx_done);
    end

    repeat (2 * CLKS_PER_BIT) @(posedge clk);   // let the last byte land

    if (rx_count != NUM_BYTES) begin
      errors++;
      $display("ERROR: received %0d of %0d bytes", rx_count, NUM_BYTES);
    end
    if (errors == 0) $display("PASS: uart loopback (%0d bytes)", NUM_BYTES);
    else             $display("FAIL: uart loopback (%0d errors)", errors);
    $finish;
  end

  // ---- watchdog: a broken DUT must fail, not hang the simulator -------------
  initial begin
    #(20 * NUM_BYTES * CLKS_PER_BIT * 10);   // ~2x the time all frames need
    $display("FAIL: uart loopback timeout (%0d of %0d bytes received)", rx_count, NUM_BYTES);
    $finish;
  end
endmodule
