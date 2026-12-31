# HDL Workspace

A local Hardware Design Language (HDL) workspace for Debian-based Linux. Write code in VS Code, then compile and simulate from the terminal with [**Icarus Verilog**](https://github.com/steveicarus/iverilog). Waveforms are viewed in [**GTKWave**](https://github.com/gtkwave/gtkwave). Nothing depends on the editor.

## Project Layout

```
/
├── src/            # Design (RTL) source files
│   └── counter.v
├── tb/             # Testbench files
│   └── tb_counter.v
├── build/          # Generated simulation binaries and waveforms (not committed)
├── Makefile        # Build, run, and waveform targets
└── README.md
```

## Requirements

- Debian or a Debian-based distribution (Ubuntu, Linux Mint, Pop!\_OS, and similar)
- [**iverilog**](https://packages.debian.org/sid/iverilog) (Icarus Verilog): compiler and simulator
- [**gtkwave**](https://packages.debian.org/sid/gtkwave): waveform viewer
- [**make**](https://packages.debian.org/sid/make): build automation
- [**Visual Studio Code**](https://code.visualstudio.com/): integrated development environment

## Setup

### 1. Install the tools

```bash
sudo apt update
sudo apt install -y iverilog gtkwave make
```

Verify the installation:

```bash
iverilog -V | head -n 1
vvp -V | head -n 1
```

### 2. Clone or create the workspace

```bash
git clone git@github.com:rfprod/hdl-workspace.git
cd hdl-workspace
code .
```

## Building and Running

All commands are run from the project root.

### Using Make (recommended)

| Command      | Action                                              |
| ------------ | --------------------------------------------------- |
| `make sim`   | Compile if sources changed, then run the simulation |
| `make wave`  | Run the simulation and open the waveform in GTKWave |
| `make clean` | Delete the `build/` directory                       |

### Using the commands directly

Without Make, compile and run manually:

```bash
mkdir -p build
iverilog -g2012 -Wall -o build/sim.out src/counter.v tb/tb_counter.v
vvp build/sim.out
```

- `-g2012` enables SystemVerilog-2012 language features.
- `-Wall` enables all compiler warnings.
- `vvp` runs the compiled simulation.

To view the waveform:

```bash
gtkwave build/tb_counter.vcd
```

## Makefile

Compile and run

```bash
make sim
```

Run and open the waveform in GTKWave

```bash
make wave
```

Delete build outputs

```bash
make clean
```

## Adding New Modules

1. Put the design in `src/<name>.v` (or `.sv`).
2. Put its testbench in `tb/tb_<name>.v`.
3. Add both files to the `SRC` and `TB` variables in the Makefile, or change the Makefile to use wildcards:

```make
SRC := $(wildcard src/*.v)
TB  := $(wildcard tb/*.v)
```

With wildcards, every testbench in `tb/` is compiled into the same simulation. If you have several testbenches, use one simulation per testbench instead. Give each testbench its own top-level module and output file.

## Waveform Dumping

Each testbench should dump its signals to a VCD file in `build/`:

```verilog
initial begin
    $dumpfile("build/tb_counter.vcd");
    $dumpvars(0, tb_counter);
end
```

## Language Support and Limitations

Icarus Verilog supports Verilog-2005 and most of SystemVerilog-2012 for RTL and directed testbenches. It does not support:

- Constrained random stimulus (`rand`, `constraint`)
- SystemVerilog assertions (SVA)
- Functional coverage (`covergroup`)
- UVM
- Full object-oriented testbench features

For synthesizable SystemVerilog or advanced verification, add [Verilator](https://www.veripool.org/verilator/) for RTL.

## Troubleshooting

- **`make: \*** missing separator`\*\*: The recipe lines in the Makefile are indented with spaces. Replace them with tabs. Make sure the [recommended extensions](./.vscode/extensions.json) are installed, as [editorconfig](./.editorconfig) handles this for you.
- **`command not found: iverilog`**: Run `sudo apt install iverilog` and check that `which iverilog` returns a path.
- **GTKWave shows no signals**: Confirm that `$dumpfile` and `$dumpvars` are in the testbench, and that the simulation ran before you opened the VCD file.
