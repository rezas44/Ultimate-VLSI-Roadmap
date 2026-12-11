// =============================================================================
// counter.sv: Parameterized up-counter with enable and async active-low reset
// -----------------------------------------------------------------------------
// The "hello world" of RTL. Things to notice:
//   * always_ff makes the designer's intent (a flip-flop) explicit
//   * non-blocking assignments (<=) in sequential logic
//   * '0 fills the vector with zeros, whatever its width
// =============================================================================
module counter #(
  parameter int WIDTH = 8
) (
  input  logic             clk,
  input  logic             rst_n,
  input  logic             en,
  output logic [WIDTH-1:0] count
);

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n)  count <= '0;
    else if (en) count <= count + 1'b1;
  end

endmodule
