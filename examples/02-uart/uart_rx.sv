// =============================================================================
// uart_rx.sv: UART receiver, 8N1, samples each bit in its middle
// -----------------------------------------------------------------------------
// Key ideas:
//   * rx comes from outside the chip (asynchronous), so it goes through a
//     2-flop synchronizer before any logic looks at it.
//   * After the falling edge of the start bit we wait HALF a bit, check that
//     the line is still low (glitch rejection), then sample every full bit.
//     The synchronizer adds two cycles of latency, but it delays every bit by
//     the same amount, so the samples still land mid-bit.
//   * HALF = CLKS_PER_BIT/2 - 1 because START counts 0..HALF, i.e. HALF+1
//     cycles; likewise DATA/STOP count 0..LAST = CLKS_PER_BIT cycles per bit.
// =============================================================================
module uart_rx #(
  parameter int CLKS_PER_BIT = 16
) (
  input  logic       clk,
  input  logic       rst_n,
  input  logic       rx,
  output logic [7:0] rx_data,
  output logic       rx_valid,   // one-cycle pulse when rx_data is updated
  output logic       rx_error    // one-cycle pulse on a bad stop bit (framing error)
);
  localparam int CW   = $clog2(CLKS_PER_BIT);
  localparam int LAST = CLKS_PER_BIT - 1;
  localparam int HALF = CLKS_PER_BIT / 2 - 1;

  // ---- 2-FF synchronizer ---------------------------------------------------
  logic rx_meta, rx_sync;
  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) {rx_sync, rx_meta} <= 2'b11;          // idle level, not a fake start bit
    else        {rx_sync, rx_meta} <= {rx_meta, rx};
  end

  // ---- receive FSM -----------------------------------------------------------
  typedef enum logic [1:0] {IDLE, START, DATA, STOP} state_t;
  state_t        state;
  logic [CW-1:0] clk_cnt;
  logic [2:0]    bit_idx;
  logic [7:0]    shreg;

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      state    <= IDLE;
      clk_cnt  <= '0;
      bit_idx  <= '0;
      shreg    <= '0;
      rx_data  <= '0;
      rx_valid <= 1'b0;
      rx_error <= 1'b0;
    end else begin
      rx_valid <= 1'b0;
      rx_error <= 1'b0;
      case (state)
        IDLE: begin
          clk_cnt <= '0;
          if (!rx_sync) state <= START;          // falling edge = start bit
        end
        START: begin
          if (clk_cnt == HALF[CW-1:0]) begin       // middle of start bit
            clk_cnt <= '0;
            bit_idx <= '0;
            // Still low at mid-bit means a real start bit; high again means a glitch.
            // (An if/else rather than `rx_sync ? IDLE : DATA`: a ternary of two enum
            // literals is a plain vector, and strict tools refuse to assign it to an
            // enum variable without a cast.)
            if (rx_sync) state <= IDLE;
            else         state <= DATA;
          end else clk_cnt <= clk_cnt + 1'b1;
        end
        DATA: begin
          if (clk_cnt == LAST[CW-1:0]) begin       // middle of a data bit
            clk_cnt <= '0;
            shreg   <= {rx_sync, shreg[7:1]};      // LSB arrives first
            if (bit_idx == 3'd7) state <= STOP;
            else                 bit_idx <= bit_idx + 1'b1;
          end else clk_cnt <= clk_cnt + 1'b1;
        end
        STOP: begin
          if (clk_cnt == LAST[CW-1:0]) begin       // middle of stop bit
            clk_cnt <= '0;
            state   <= IDLE;
            if (rx_sync) begin
              rx_data  <= shreg;
              rx_valid <= 1'b1;
            end else begin
              rx_error <= 1'b1;
            end
          end else clk_cnt <= clk_cnt + 1'b1;
        end
        default: state <= IDLE;
      endcase
    end
  end
endmodule
