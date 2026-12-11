// =============================================================================
// pwm.sv: 8-bit PWM generator: a tiny, complete design to push through RTL -> GDS
// -----------------------------------------------------------------------------
// pwm_out is high for `duty` out of every 256 clock cycles.
// duty = 0 -> always low, duty = 255 -> high 255/256 of the time.
// duty is captured at the start of each period so changes never cause glitches.
// =============================================================================
module pwm (
  input  logic       clk,
  input  logic       rst_n,
  input  logic       en,
  input  logic [7:0] duty,
  output logic       pwm_out
);
  logic [7:0] cnt;
  logic [7:0] duty_q;

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      cnt     <= '0;
      duty_q  <= '0;
      pwm_out <= 1'b0;
    end else if (en) begin
      cnt     <= cnt + 1'b1;
      if (cnt == 8'hFF) duty_q <= duty;   // update only at the period boundary
      pwm_out <= (cnt < duty_q);
    end else begin
      pwm_out <= 1'b0;
    end
  end
endmodule
