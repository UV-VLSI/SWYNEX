# SWYNEX – VLSI Design Internship

This repository contains the project work completed as part of the SWYNEX VLSI Design Internship.

---

# Task 01 – Specify Logic

## 1. Project Overview

This task specifies the behavior of a simulated digital controller using the supplied synthetic practice dataset, data dictionary, and validation template.

## 2. Input Files

- `input/practice-data.csv`
- `input/data-dictionary.csv`
- `input/validation-template.csv`

The original input files have been preserved.

## 3. Logic Specification

The controller output is HIGH only when:

- `reset = 0`
- `enable = 1`
- `input_a = 1`
- `input_b = 1`

Boolean equation:

`Y = (~reset) & enable & input_a & input_b`

The logic is combinational because the supplied dataset does not define clocked behavior.

## 4. Truth Table

The complete 16-record truth table is available at:

`output/truth-table.csv`

## 5. Validation

Validation was performed using Python.

- All 16 original records matched the specified logic.
- T01: Normal input passed.
- T02: Missing or empty input was rejected.
- T03: Constraint violation was rejected.

## 6. Reproducibility

Run from the project root:

`python3 scripts/validate_data.py`

## 7. Evidence

Validation output:

`evidence/validation-log.txt`

## 8. Assumptions

- Inputs are binary values (0 or 1).
- Reset is active HIGH.
- Reset forces the output LOW.
- No clock or internal state is specified.

---

# Task 02 – Write Verilog

## 1. Project Overview

This task implements a small synthesizable digital controller using Verilog HDL.

The implementation follows the functional behavior identified in the supplied synthetic practice dataset.

## 2. RTL Source

Verilog source:

`rtl/digital_controller.v`

Module name: `digital_controller`

## 3. Input and Output Signals

| Signal | Direction | Description |
|---|---|---|
| reset | Input | Active-HIGH reset |
| enable | Input | Controller enable |
| input_a | Input | First data input |
| input_b | Input | Second data input |
| output_y | Output | Controller output |

## 4. Functional Description

The output becomes HIGH only when reset is LOW and all three remaining inputs are HIGH.

The implementation uses combinational logic with a continuous assignment.

## 5. Design Decisions

- Implemented using synthesizable Verilog.
- Used a combinational logic architecture.
- No clock or sequential elements are required.
- No additional input signals or external dependencies were introduced.
- The original synthetic practice dataset is used as the functional reference.

## 6. Assumptions and Limitations

- All functional inputs are binary (0 or 1).
- Reset is interpreted as active HIGH.
- Reset forces the output LOW.
- Unknown simulation values are not treated as physical input conditions.
- No timing, clock frequency, or sequential behavior was specified.
- Hardware synthesis and FPGA implementation have not been claimed.

## 7. RTL Compilation

The RTL can be checked using Icarus Verilog:

`iverilog -tnull -s digital_controller rtl/digital_controller.v`

## 8. Source Control

Task 02 RTL was committed and pushed to the GitHub repository.

Commit: `1804d03`

---

# Tools Used

- Verilog HDL
- Python 3
- Icarus Verilog
- Git and GitHub
- Visual Studio Code

# Project Scope

This repository maintains separate documentation and implementation records for Task 01 and Task 02. All supplied practice inputs are fictional synthetic data.

Further verification, synthesis, and hardware implementation should only be claimed when supported by corresponding evidence.
---

# Task 03 – Digital Controller Simulation

## 1. Overview

Task 03 focuses on simulating and verifying the digital controller
developed during the previous tasks.

The existing Task 02 RTL design was used without changing its
Boolean functionality.

## 2. Design Specification

The controller has four inputs and one output:

- reset
- enable
- input_a
- input_b
- output_y

Boolean expression:

    output_y = (~reset) & enable & input_a & input_b

The output becomes HIGH only when reset is LOW and all
three control/data inputs are HIGH.

## 3. Simulation Environment

Tools used:

- Verilog HDL
- Icarus Verilog
- Surfer waveform viewer
- Git and GitHub

## 4. Verification Methodology

A self-checking Verilog testbench was developed to exhaustively
test all 16 possible binary input combinations.

Each input combination is applied for 10 ns.
The observed output is compared against the expected output.

## 5. Simulation Results

| Parameter | Result |
|-----------|--------|
| Total test cases | 16 |
| Passed | 16 |
| Failed | 0 |
| Pass percentage | 100% |
| Final status | ALL TESTS PASSED |

## 6. Verification Evidence

The following evidence is included:

- evidence/simulation-log.txt
- evidence/validation-log.txt
- evidence/waveforms/digital_controller.vcd
- output/simulation-results.csv
- output/tb.png

The VCD waveform can be opened using Surfer.

## 7. Assumptions and Design Decisions

Refer to:

- docs/assumptions.md
- docs/design-decisions.md

## 8. Limitations

This task demonstrates functional RTL simulation only.

No physical hardware validation, synthesis-based timing analysis,
power analysis, or silicon characterization was performed.

## 9. Conclusion

All 16 binary input combinations were successfully simulated.
The observed controller output matched the expected Boolean
function for every test case.

Task 03 simulation and functional verification completed
successfully.
---

# Task 04 – Simulation Report and Timing Documentation

## Overview

Task 04 documents the timing assumptions, simulation results and waveform behaviour of the digital controller developed in the previous tasks.

The existing Task 03 RTL and simulation evidence were reused without modification.

## Tools

- Verilog HDL
- Icarus Verilog
- Surfer waveform viewer
- Git and GitHub

## Timing Summary

| Parameter | Value |
|---|---|
| Time unit | 1 ns |
| Precision | 1 ps |
| Test-vector interval | 10 ns |
| Total test vectors | 16 |
| Total simulation time | 160 ns |

## Validation Summary

| Total tests | Passed | Failed |
|---:|---:|---:|
| 16 | 16 | 0 |

Three representative validation cases are documented in the Task 04 simulation report.

## Evidence

- `evidence/simulation-log.txt`
- `evidence/waveforms/digital_controller.vcd`
- `output/simulation-results.csv`
- `evidence/task04-waveform.png`

## Report

See `docs/task04-simulation-report.md` for the complete simulation report, validation cases, timing assumptions, waveform observations, design decisions and limitations.

## Limitations

This work demonstrates functional RTL simulation only. Physical propagation delay, power consumption, hardware performance and post-layout timing were not measured.

**Task 04 documentation completed.**