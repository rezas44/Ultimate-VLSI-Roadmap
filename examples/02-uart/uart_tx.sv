// =============================================================================
// uart_tx.sv: UART transmitter, 8N1 (8 data bits, no parity, 1 stop bit)
// -----------------------------------------------------------------------------
// CLKS_PER_BIT = f_clk / baud_rate   (e.g. 50 MHz / 115200 = 434)
// Pulse tx_start for one cycle while idle to send tx_data, LSB first.
// tx_start is ignored while a frame is in flight (tx_busy = 1).
//
// Every bit (start, 8 data, stop) lasts exactly CLKS_PER_BIT cycles: clk_cnt
// runs 0..LAST and bit_end marks the last cycle of the current bit.
// tx is a flop output, so the line never glitches between bits.
// =============================================================================
module uart_tx #(
  parameter int CLKS_PER_BIT = 16
) (
  input  logic       clk,
  input  logic       rst_n,
  input  logic       tx_start,
  input  logic [7:0] tx_data,
  output logic       tx,
  output logic       tx_busy,
  output logic       tx_done     // one-cycle pulse at the end of the stop bit
);
  localparam int CW   = $clog2(CLKS_PER_BIT);
  localparam int LAST = CLKS_PER_BIT - 1;

  typedef enum logic [1:0] {IDLE, START, DATA, STOP} state_t;
  state_t        state;
  logic [CW-1:0] clk_cnt;
  logic [2:0]    bit_idx;
  logic [7:0]    shreg;
  logic          bit_end;

  assign bit_end = (clk_cnt == LAST[CW-1:0]);
  assign tx_busy = (state != IDLE);

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      state   <= IDLE;
      tx      <= 1'b1;       // UART line idles high
      clk_cnt <= '0;
      bit_idx <= '0;
      shreg   <= '0;
      tx_done <= 1'b0;
    end else begin
      tx_done <= 1'b0;
      clk_cnt <= bit_end ? '0 : clk_cnt + 1'b1;   // overridden in IDLE below
      case (state)
        IDLE: begin
          tx      <= 1'b1;
          clk_cnt <= '0;
          if (tx_start) begin
            shreg <= tx_data;
            tx    <= 1'b0;     // start bit
            state <= START;
          end
        end
        START: if (bit_end) begin
          tx      <= shreg[0];
          bit_idx <= 3'd0;
          state   <= DATA;
        end
        DATA: if (bit_end) begin
          if (bit_idx == 3'd7) begin
            tx    <= 1'b1;     // stop bit
            state <= STOP;
          end else begin
            bit_idx <= bit_idx + 1'b1;
            tx      <= shreg[bit_idx + 3'd1];
          end
        end
        STOP: if (bit_end) begin
          tx_done <= 1'b1;
          state   <= IDLE;
        end
        default: state <= IDLE;
      endcase
    end
  end
endmodule
