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