# cocotb Makefile for sync_fifo
#   pip install cocotb      (also bundled in OSS CAD Suite)
#   make                    # Icarus Verilog
#   make SIM=verilator      # Verilator
#
# cocotb passes -g2012 to Icarus itself, and sets the default timescale
# (COCOTB_HDL_TIMEUNIT/TIMEPRECISION = 1ns/1ps) for RTL that has none.
SIM ?= icarus
TOPLEVEL_LANG ?= verilog
VERILOG_SOURCES = $(abspath ../sync_fifo.sv)

# cocotb 2.x names, plus the 1.x names for older installs. When both are set
# to the same value, 2.x uses them silently.
COCOTB_TOPLEVEL     = sync_fifo
COCOTB_TEST_MODULES = test_sync_fifo
TOPLEVEL            = sync_fifo
MODULE              = test_sync_fifo

include $(shell cocotb-config --makefiles)/Makefile.sim
