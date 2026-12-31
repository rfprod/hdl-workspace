---
name: Bug report
about: Report a reproducible problem with the project on Linux
title: ""
labels: bug
assignees: ""
---

**Describe the bug**
A clear and concise description of what went wrong and what you observed.

**Environment**

- Linux distribution and version: [e.g. Ubuntu 24.04, Fedora 40, Arch Linux (rolling)]
- Kernel: [output of `uname -r`]
- Toolchain and versions: [e.g. Icarus Verilog 12.0, Verilator 5.020, Yosys 0.38]
- Project version or commit: [e.g. v1.2.0, or output of `git rev-parse --short HEAD`]

**Minimal reproduction**
Provide the smallest design and testbench that shows the problem.

1. Clone the repository and check out the version or commit above.
2. Run the command below from the project root:

```bash
# Replace with the exact command you ran
make sim
```

3. Describe what happened.

**Verilog source**
Paste the minimal module and testbench that reproduce the bug. Remove anything that is not needed to trigger it.

```verilog
// module and testbench here
```

**Command output**
Paste the full terminal output, including error and warning messages. For long logs, wrap them in `<details>` tags so the issue stays readable.

```text
paste output here
```

**Expected behavior**
A clear and concise description of what you expected to happen.

**Additional context**
Add waveform files (VCD), screenshots of GTKWave, or anything you have already tried. You can attach files by dragging them into this box.

**Preconditions for fixing**
_This section is filled in by the maintainers._
