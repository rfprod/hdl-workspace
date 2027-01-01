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

- [**Debian**](https://www.debian.org/) or a [Debian-based](https://www.debian.org/derivatives/) distribution.
- [**iverilog**](https://packages.debian.org/sid/iverilog) (Icarus Verilog): compiler and simulator
- [**verilator**](https://packages.debian.org/sid/verilator): linter and cycle-based simulator
- [**gtkwave**](https://packages.debian.org/sid/gtkwave): waveform viewer
- [**make**](https://packages.debian.org/sid/make): build automation
- [**Visual Studio Code**](https://code.visualstudio.com/): integrated development environment

## Setup

Install the tools and confirm they are on your path:

```bash
sudo apt update
sudo apt install -y iverilog verilator yosys gtkwave make
iverilog -V | head -n 1
verilator --version
yosys -V
```

Clone the repository and open it:

```bash
git clone git@github.com:rfprod/hdl-workspace.git
cd hdl-workspace
code .
```

## Usage

Run these commands from the project root.

| Command      | Action                                                          |
| ------------ | --------------------------------------------------------------- |
| `make lint`  | Lint the RTL with Verilator                                     |
| `make sim`   | Compile if sources changed, then run the simulation             |
| `make test`  | Run the simulation and fail if the testbench reports an error   |
| `make synth` | Synthesize the design to `build/counter_synth.v`                |
| `make wave`  | Run the simulation and open the waveform in GTKWave             |
| `make clean` | Delete the `build/` directory                                   |

### Without Make

```bash
mkdir -p build
iverilog -g2012 -Wall -o build/sim.out src/counter.v tb/tb_counter.v
vvp build/sim.out
gtkwave build/tb_counter.vcd
```

`-g2012` enables SystemVerilog-2012 features, and `-Wall` enables all compiler warnings.

## Adding a Module

1. Add the design to `src/<name>.v`.
2. Add its testbench to `tb/tb_<name>.v`.
3. Add both files to the `SRC` and `TB` variables in the Makefile, and create a simulation target for the testbench.

Each testbench needs its own simulation target. Compiling several testbenches into one simulation runs them all together, which makes failures hard to attribute.

## Waveform Dumping

Each testbench should dump its signals to a VCD file in `build/`:

```verilog
initial begin
    $dumpfile("build/tb_counter.vcd");
    $dumpvars(0, tb_counter);
end
```

Testbenches should also print `PASS` or `FAIL` on completion, because `make test` uses that output to decide whether the run succeeded.

## Troubleshooting

- **`make: \*** missing separator`\*\*: The recipe lines in the Makefile are indented with spaces. Replace them with tabs. Make sure the [recommended extensions](./.vscode/extensions.json) are installed, as [editorconfig](./.editorconfig) handles this for you.
- **`command not found: <tool>`**: Install the package and check that `command -v <tool>` returns a path.
- **GTKWave shows no signals**: Confirm that `$dumpfile` and `$dumpvars` are in the testbench, and that the simulation ran before you opened the VCD file.
