// =============================================================================
// tb_sync_fifo.sv: Random-stimulus, self-checking testbench
// -----------------------------------------------------------------------------
// A reference model (a simple array used as a queue) mirrors every accepted
// write and read. Random wr_en / rd_en with a tunable bias pushes the FIFO
// into both full and empty, which we check were actually reached (coverage!).
// =============================================================================
`timescale 1ns/1ps
module tb_sync_fifo;
  localparam int WIDTH  = 8;
  localparam int DEPTH  = 8;
  localparam int CYCLES = 2000;

  logic                   clk = 1'b0, rst_n = 1'b0;
  logic                   wr_en = 1'b0, rd_en = 1'b0;
  logic [WIDTH-1:0]       wr_data = '0;
  logic [WIDTH-1:0]       rd_data;
  logic                   full, empty;
  logic [$clog2(DEPTH):0] count;

  // reference model: circular buffer big enough to never wrap during the test
  logic [WIDTH-1:0] model [0:CYCLES-1];
  int head = 0, tail = 0;     // pop from head, push at tail
  int errors = 0;
  int saw_full = 0, saw_empty = 0;

  sync_fifo #(.WIDTH(WIDTH), .DEPTH(DEPTH)) dut (
    .clk(clk), .rst_n(rst_n),
    .wr_en(wr_en), .wr_data(wr_data), .full(full),
    .rd_en(rd_en), .rd_data(rd_data), .empty(empty),
    .count(count)
  );

  always #5 clk = ~clk;

  // ---- checker: compare against the model at every clock edge --------------
  // At posedge we see the DUT state from *before* this edge, which is exactly
  // what the DUT acts on. So "rd_en && !empty" here means "a pop happens now".
  always @(posedge clk) if (rst_n) begin
    if (full)  saw_full++;
    if (empty) saw_empty++;

    if (count !== tail - head) begin
      errors++;
      $display("[%0t] ERROR: count=%0d model=%0d", $time, count, tail - head);
    end
    if (rd_en && !empty) begin
      if (rd_data !== model[head]) begin
        errors++;
        $display("[%0t] ERROR: rd_data=0x%02h expected 0x%02h", $time, rd_data, model[head]);
      end
      head++;
    end
    if (wr_en && !full) begin
      model[tail] = wr_data;
      tail++;
    end
  end

  // ---- stimulus: three phases with different read/write bias ----------------
  initial begin
    $dumpfile("sync_fifo.vcd");
    $dumpvars(0, tb_sync_fifo);

    repeat (2) @(posedge clk);
    @(negedge clk) rst_n = 1'b1;

    for (int i = 0; i < CYCLES - 1; i++) begin
      @(negedge clk);
      wr_data = $random;
      if      (i < CYCLES/3)   begin wr_en = ({$random} % 4) != 0; rd_en = ({$random} % 4) == 0; end // mostly write
      else if (i < 2*CYCLES/3) begin wr_en = ({$random} % 4) == 0; rd_en = ({$random} % 4) != 0; end // mostly read
      else                     begin wr_en = {$random} % 2;        rd_en = {$random} % 2;        end // balanced
    end

    @(negedge clk) begin wr_en = 1'b0; rd_en = 1'b0; end
    @(posedge clk) #1;   // #1: let the checker finish this edge before we report

    if (saw_full == 0)  begin errors++; $display("ERROR: FIFO never became full (coverage hole)");  end
    if (saw_empty == 0) begin errors++; $display("ERROR: FIFO never became empty (coverage hole)"); end

    if (errors == 0) $display("PASS: sync_fifo (%0d writes, %0d reads, full seen %0d cycles)", tail, head, saw_full);
    else             $display("FAIL: sync_fifo (%0d errors)", errors);
    $finish;
  end
endmodule
