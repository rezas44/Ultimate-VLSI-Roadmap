# =============================================================================
# constraints.sdc: Timing constraints for pwm (SDC = Synopsys Design Constraints)
# -----------------------------------------------------------------------------
# The same SDC syntax is understood by OpenSTA/OpenROAD, PrimeTime, Tempus,
# Design Compiler and Genus. Every number here is a design decision: change
# them and watch how the timing reports change.
# =============================================================================

# 100 MHz clock on port clk
create_clock -name clk -period 10.0 [get_ports clk]

# Margin for jitter + clock-tree skew we haven't built yet.
# The transition only matters before CTS: after CTS the flow propagates the
# real clock tree and uses its actual slews.
set_clock_uncertainty 0.25 [get_clocks clk]
set_clock_transition  0.15 [get_clocks clk]

# Assume the outside world uses 20% of the cycle before/after our ports
set_input_delay  2.0 -clock clk [get_ports {en duty[*]}]
set_output_delay 2.0 -clock clk [get_ports pwm_out]

# Async reset is not timed like data (its release would be synchronized on a real chip)
set_false_path -from [get_ports rst_n]

# Inputs are driven by a modest inverter, not an ideal source (without this,
# input slews are zero and the timing looks better than it really is).
# sky130_fd_sc_hd is LibreLane's default library for SKY130.
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin Y [get_ports {rst_n en duty[*]}]

# Each output drives ~50 fF of load (the library's unit is pF)
set_load 0.05 [all_outputs]
