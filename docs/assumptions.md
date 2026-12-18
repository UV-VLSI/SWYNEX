# Task 03 – Simulation Assumptions

## Project
Digital Controller – Combinational RTL Simulation

## Assumptions

1. The controller is a combinational digital circuit.
2. All four inputs are single-bit binary signals.
3. Reset is active HIGH and forces the output LOW.
4. Enable must be HIGH for the output to become HIGH.
5. Both input_a and input_b must be HIGH to activate the output.
6. The output is expected to settle after combinational propagation.
7. The testbench applies all 16 possible binary input combinations.
8. Each test vector is held for 10 ns before checking the output.
9. The simulation uses Verilog with a 1 ns time unit and 1 ps precision.
10. No physical hardware or fabricated circuit is involved.

## Expected Behaviour

output_y = (~reset) & enable & input_a & input_b

The output is HIGH only when:
- reset = 0
- enable = 1
- input_a = 1
- input_b = 1

## Limitations

- No gate-level timing analysis was performed.
- No power or area analysis was performed.
- No FPGA or ASIC hardware validation was performed.
- Unknown (X) and high-impedance (Z) input conditions were not included.
- The simulation verifies functional behaviour only.
