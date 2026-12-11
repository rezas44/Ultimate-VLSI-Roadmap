"""
test_sync_fifo.py: Verify sync_fifo.sv in Python with cocotb.

    cd examples/03-sync-fifo/cocotb && make        # uses Icarus Verilog by default

Same idea as the SystemVerilog testbench: drive random traffic, keep a
reference model (a Python deque), and compare on every pop. Python makes the
model and the random stimulus very short to write; that's why cocotb is popular.
"""
import random
from collections import deque

import cocotb
from cocotb.clock import Clock
from cocotb.triggers import FallingEdge, RisingEdge

DEPTH = 16  # must match the HDL parameter default


async def reset(dut):
    """Hold reset for a few cycles with all inputs at a known value."""
    dut.rst_n.value = 0
    dut.wr_en.value = 0
    dut.rd_en.value = 0
    dut.wr_data.value = 0
    for _ in range(3):
        await RisingEdge(dut.clk)
    dut.rst_n.value = 1
    await RisingEdge(dut.clk)


@cocotb.test()
async def test_fill_and_drain(dut):
    """Fill to full, check full flag, then drain and check order."""
    # Positional "ns" works in cocotb 1.x (units=) and 2.x (unit=) alike.
    cocotb.start_soon(Clock(dut.clk, 10, "ns").start())
    await reset(dut)
    assert dut.empty.value == 1, "FIFO should be empty after reset"

    data = [random.randrange(256) for _ in range(DEPTH)]
    for d in data:
        await FallingEdge(dut.clk)
        dut.wr_en.value = 1
        dut.wr_data.value = d
    await FallingEdge(dut.clk)
    dut.wr_en.value = 0
    assert dut.full.value == 1, "FIFO should be full"
    assert dut.count.value == DEPTH, f"count is {int(dut.count.value)}, expected {DEPTH}"

    # rd_data shows the head of the FIFO (show-ahead), so check it *before* popping
    for expected in data:
        assert dut.rd_data.value == expected, f"got {dut.rd_data.value}, expected {expected}"
        dut.rd_en.value = 1
        await FallingEdge(dut.clk)
    dut.rd_en.value = 0
    assert dut.empty.value == 1, "FIFO should be empty after draining"


@cocotb.test()
async def test_random_traffic(dut):
    """Random simultaneous reads/writes against a Python reference model."""
    cocotb.start_soon(Clock(dut.clk, 10, "ns").start())
    await reset(dut)

    model = deque()
    for _ in range(2000):
        # At the falling edge the FIFO state is stable: it is exactly what the
        # DUT will act on at the next rising edge.
        await FallingEdge(dut.clk)
        full = dut.full.value == 1
        empty = dut.empty.value == 1

        wr = random.random() < 0.5
        rd = random.random() < 0.5
        data = random.randrange(256)

        if rd and not empty:
            expected = model.popleft()
            assert dut.rd_data.value == expected, f"got {dut.rd_data.value}, expected {expected}"
        if wr and not full:
            model.append(data)

        dut.wr_en.value = int(wr)
        dut.rd_en.value = int(rd)
        dut.wr_data.value = data

    dut._log.info("random traffic OK, %d items left in FIFO", len(model))
