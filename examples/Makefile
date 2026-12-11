# =============================================================================
# Run every example with open-source tools (OSS CAD Suite has all of them)
#
#   make              # lint + simulate + formal + synth
#   make sim          # simulate all examples with Icarus Verilog
#   make lint         # lint all RTL with Verilator
#   make formal       # prove the sync FIFO properties with SymbiYosys
#   make synth        # synthesize all RTL with Yosys (generic gates)
#   make cocotb       # Python testbench for the sync FIFO
#   make sim-02-uart  # just one example (also lint-02-uart)
# =============================================================================
EXAMPLES := 01-counter 02-uart 03-sync-fifo 04-async-fifo
BUILD    := build

# RTL files of an example = every .sv that isn't a testbench
rtl_of = $(filter-out $(1)/tb_%,$(wildcard $(1)/*.sv))

.PHONY: all sim lint lint-asic formal synth cocotb clean
all: lint sim formal synth

# The RTL has no `timescale (the testbench sets it), which is normal practice.
# -Wno-timescale silences Icarus's warning about the mix.
# `vvp | tee` hides vvp's exit code, so success is decided by the PASS line.
sim: $(addprefix sim-,$(EXAMPLES))
sim-%:
	@mkdir -p $(BUILD)
	iverilog -g2012 -Wall -Wno-timescale -o $(BUILD)/$*.vvp $(wildcard $*/*.sv)
	cd $(BUILD) && vvp -n $*.vvp | tee $*.log
	@grep -q '^PASS' $(BUILD)/$*.log

lint: $(addprefix lint-,$(EXAMPLES)) lint-asic
lint-asic:
	verilator --lint-only -Wall 05-asic-flow/src/pwm.sv
lint-%:
	@for f in $(call rtl_of,$*); do \
	  echo "verilator --lint-only -Wall $$f"; \
	  verilator --lint-only -Wall $$f || exit 1; \
	done

formal:
	cd 03-sync-fifo && sby -f sync_fifo.sby

synth:
	@mkdir -p $(BUILD)
	@for f in $(foreach e,$(EXAMPLES),$(call rtl_of,$(e))) 05-asic-flow/src/pwm.sv; do \
	  top=$$(basename $$f .sv); echo "yosys: $$top"; \
	  yosys -q -l $(BUILD)/synth_$$top.log -p "read_verilog -sv $$f; synth -top $$top; stat" || exit 1; \
	done

# cocotb 1.x exits 0 even when a test fails, so also look for failures in
# the JUnit results file (cocotb 2.x already fails the make on its own).
cocotb:
	$(MAKE) -C 03-sync-fifo/cocotb
	@! grep -q '<failure' 03-sync-fifo/cocotb/results.xml

clean:
	$(RM) -r $(BUILD) 03-sync-fifo/sync_fifo_prove 03-sync-fifo/sync_fifo_cover \
	         03-sync-fifo/cocotb/sim_build 03-sync-fifo/cocotb/results.xml 05-asic-flow/runs
