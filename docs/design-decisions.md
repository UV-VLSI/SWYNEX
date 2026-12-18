# Task 03 – Design Decisions

## 1. Design Approach

The existing Task 02 combinational RTL implementation was retained.
No changes were made to the controller's Boolean functionality.

## 2. RTL Design

The output is implemented using a continuous Verilog assignment:

assign output_y = (~reset) & enable & input_a & input_b;

## 3. Verification Approach

A self-checking Verilog testbench was used.

The verification process:
- Instantiates the digital_controller module.
- Applies all 16 possible binary input combinations.
- Waits 10 ns after each input assignment.
- Compares the observed output with the expected output.
- Records PASS or FAIL for each test.
- Reports the final verification summary.

## 4. Simulation Tools

- Icarus Verilog: RTL compilation and simulation.
- Surfer: VCD waveform inspection.
- Git: Version control and project submission.

## 5. Evidence

- evidence/simulation-log.txt
- evidence/waveforms/digital_controller.vcd
- output/simulation-results.csv
- output/tb.png

## 6. Verification Result

Total test cases: 16
Passed: 16
Failed: 0

Final status: ALL TESTS PASSED

## 7. Limitations

The results demonstrate functional RTL simulation only.
They do not establish physical device performance, silicon
correctness, power consumption, or implementation timing.
