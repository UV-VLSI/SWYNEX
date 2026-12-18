
`timescale 1ns/1ps

module digital_controller_tb;

    reg reset;
    reg enable;
    reg input_a;
    reg input_b;

    wire output_y;

    integer i;
    integer errors;
    integer result_file;

    // Instantiate the Device Under Test (DUT)
    digital_controller dut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .output_y(output_y)
    );

    initial begin

        // Initialize simulation
        reset  = 0;
        enable = 0;
        input_a = 0;
        input_b = 0;
        errors = 0;

        // Generate waveform
        $dumpfile("evidence/waveforms/digital_controller.vcd");
        $dumpvars(0, digital_controller_tb);

        // Open CSV validation results
        result_file = $fopen("output/simulation-results.csv", "w");

        if (result_file == 0) begin
            $display("ERROR: Could not open results CSV.");
            $finish;
        end

        $fdisplay(result_file,
            "Test_ID,Reset,Enable,Input_A,Input_B,Expected,Observed,Status");

        $display("==========================================");
        $display(" SWYNEX TASK 03 - DIGITAL CONTROLLER");
        $display(" COMBINATIONAL RTL SIMULATION");
        $display("==========================================");

        // Exhaustive verification: all 16 input combinations
        for (i = 0; i < 16; i = i + 1) begin

            {reset, enable, input_a, input_b} = i[3:0];

            // Allow combinational logic to settle
            #10;

            if (output_y === ((~reset) & enable & input_a & input_b)) begin

                $display(
                    "TEST %02d: R=%b E=%b A=%b B=%b Y=%b PASS",
                    i+1, reset, enable, input_a, input_b, output_y
                );

                $fdisplay(result_file,
                    "%02d,%b,%b,%b,%b,%b,%b,PASS",
                    i+1, reset, enable, input_a, input_b,
                    ((~reset) & enable & input_a & input_b),
                    output_y
                );

            end
            else begin

                errors = errors + 1;

                $display(
                    "TEST %02d: R=%b E=%b A=%b B=%b Y=%b FAIL",
                    i+1, reset, enable, input_a, input_b, output_y
                );

                $fdisplay(result_file,
                    "%02d,%b,%b,%b,%b,%b,%b,FAIL",
                    i+1, reset, enable, input_a, input_b,
                    ((~reset) & enable & input_a & input_b),
                    output_y
                );

            end

        end

        $fclose(result_file);

        $display("------------------------------------------");
        $display("TOTAL TESTS : 16");
        $display("PASSED      : %0d", 16-errors);
        $display("FAILED      : %0d", errors);

        if (errors == 0) begin
            $display("FINAL STATUS: ALL TESTS PASSED");
        end
        else begin
            $display("FINAL STATUS: VERIFICATION FAILED");
            $fatal(1, "Controller verification failed.");
        end

        $display("==========================================");

        $finish;

    end

endmodule
