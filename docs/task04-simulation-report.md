# Task 04 – Simulation Report and Timing Documentation

## 1. Project Overview

This task documents the timing assumptions, simulation results and waveform behaviour of the SWYNEX digital controller.

The existing Task 03 RTL implementation and simulation results were reused without modifying the controller.

## 2. Design Specification

The digital controller has four inputs and one output:

- Reset
- Enable
- Input A
- Input B
- Output Y

Boolean expression:

\[
Y = \overline{Reset} \cdot Enable \cdot A \cdot B
\]

The output becomes HIGH only when reset is LOW and all other inputs are HIGH.

## 3. Tools Used

- Verilog HDL
- Icarus Verilog – compilation and simulation
- Surfer – waveform inspection
- Git and GitHub – version control

## 4. Timing Assumptions

| Parameter | Value |
|---|---|
| Simulation time unit | 1 ns |
| Time precision | 1 ps |
| Input vector interval | 10 ns |
| Total test vectors | 16 |
| Total simulation duration | 160 ns |
| Physical propagation delay | Not measured |

The 10 ns interval represents the time for which each test vector is applied. It is not a measured physical propagation delay.

## 5. Validation Results

Three representative validation cases are presented below.

| Test | Reset | Enable | A | B | Expected Y | Observed Y | Result |
|---|---:|---:|---:|---:|---:|---:|---|
| TC01 | 0 | 0 | 0 | 0 | 0 | 0 | PASS |
| TC02 | 0 | 1 | 1 | 1 | 1 | 1 | PASS |
| TC03 | 1 | 1 | 1 | 1 | 0 | 0 | PASS |

The complete simulation covered all 16 binary input combinations.

- Total tests: 16
- Passed: 16
- Failed: 0
- Pass rate: 100%

## 6. Waveform Observation

The generated VCD waveform was inspected using Surfer.

The output remains LOW for all input combinations except when:

- Reset = 0
- Enable = 1
- Input A = 1
- Input B = 1

The output becomes HIGH for this valid combination.

## 7. Design Decisions

1. The existing combinational RTL implementation was retained.
2. Exhaustive testing was used to cover all 16 binary combinations.
3. A 10 ns test-vector interval was used for simulation observation.
4. The existing testbench and generated waveform were reused.
5. No physical hardware measurements were claimed.

## 8. Assumptions and Limitations

- The controller is treated as a combinational circuit.
- Reset is active HIGH.
- Inputs are assumed to be valid binary signals.
- No physical propagation delay was measured.
- No post-layout timing analysis was performed.
- No power, area or silicon characterization was performed.
- Results demonstrate functional RTL simulation only.

## 9. Conclusion

The existing digital controller simulation successfully verified all 16 possible binary input combinations.

The expected and observed outputs matched in every test case. Waveform observations confirmed the specified Boolean behaviour.

Task 04 documents the simulation timing assumptions, validation evidence, design decisions and limitations without claiming physical timing signoff.