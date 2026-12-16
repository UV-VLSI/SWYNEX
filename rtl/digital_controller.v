
module digital_controller (
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output wire output_y
);

    // Task 02: Combinational digital controller
    // Output is HIGH when reset is LOW
    // and enable, input_a and input_b are HIGH.

    assign output_y = (~reset) & enable & input_a & input_b;

endmodule
