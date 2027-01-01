SHELL := /bin/bash
.SHELLFLAGS := -eo pipefail -c

SRC_DIR := src
TB_DIR  := tb
BUILD   := build

SRCS   := $(SRC_DIR)/counter.v
TB     := $(TB_DIR)/tb_counter.v
OUT    := $(BUILD)/sim.out
LOG    := $(BUILD)/sim.log
NETLIST := $(BUILD)/counter_synth.v

IVFLAGS := -g2012 -Wall\

PROJECT_VERSION := $(strip $(shell cat VERSION))

.PHONY: all lint sim test synth wave version clean

all: lint test synth

$(BUILD):
	mkdir -p $(BUILD)

lint:
	verilator --lint-only -Wall $(SRCS)

$(OUT): $(SRCS) $(TB) | $(BUILD)
	iverilog $(IVFLAGS) -o $(OUT) $(SRCS) $(TB)

sim: $(OUT)
	vvp -n $(OUT)

test: $(OUT) | $(BUILD)
	vvp -n $(OUT) | tee $(LOG)
	! grep -q "FAIL" $(LOG)
	grep -q "PASS" $(LOG)

synth: $(SRCS) | $(BUILD)
	yosys -q -p "read_verilog $(SRCS); synth -top counter; stat; write_verilog -noattr $(NETLIST)"

wave: $(OUT)
	vvp -n $(OUT) > /dev/null
	gtkwave $(BUILD)/tb_counter.vcd &

version:
	@echo $(PROJECT_VERSION)

clean:
	rm -rf $(BUILD)/*
