module Mux2to1(
    input Sel,                  // Selector signal
    input [31:0] In_A,          // First input
    input [31:0] In_B,          // Second input
    output [31:0] Out_W         // Output
);

    assign Out_W = ~Sel ? In_A : In_B; // Output based on selector

endmodule
