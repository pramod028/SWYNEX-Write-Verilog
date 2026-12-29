// SWYNEX Task 2: combinational digital controller (synthetic practice case)
// out = 1 only when reset = 0 and enable, input_a, input_b are all 1.
module controller (
    input  wire reset,     // active high, overrides everything
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output wire out
);
    assign out = ~reset & enable & input_a & input_b;
endmodule
