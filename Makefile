SRC := src/counter.v
TB  := tb/tb_counter.v
OUT := build/sim.out

sim: $(OUT)
	vvp $(OUT)

$(OUT): $(SRC) $(TB)
	@mkdir -p build
	iverilog -g2012 -Wall -o $(OUT) $(SRC) $(TB)

wave: sim
	gtkwave build/tb_counter.vcd &

clean:
	rm -rf build/*

.PHONY: sim wave clean
