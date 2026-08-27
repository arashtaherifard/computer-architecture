module Mux4to1(
    input [1:0] Sel,            // Selector signal
    input [31:0] In_A,          // First input
    input [31:0] In_B,          // Second input
    input [31:0] In_C,          // Third input
    input [31:0] In_D,          // Fourth input
    output reg [31:0] Out_W     // Output
);

    always @(In_A or In_B or In_C or In_D or Sel) begin
        if (Sel == 2'b00)
            Out_W <= In_A;
        else if (Sel == 2'b01)
            Out_W <= In_B;
        else if (Sel == 2'b10)
            Out_W <= In_C;
        else if (Sel == 2'b11)
            Out_W <= In_D;
        else
            Out_W <= 32'bz; // High-impedance state (optional, rarely used in synthesis)
    end

endmodule
