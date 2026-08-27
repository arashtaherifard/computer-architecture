module BranchController(
    input [2:0] Branch_E,      // Branch control signal
    input [1:0] Jump_E,        // Jump control signal
    input       Zero_Flag,     // Zero flag
    output reg [1:0] PC_Src_E  // PC source control output
);

    always @(Jump_E, Zero_Flag, Branch_E) begin
        if (Branch_E == 3'b000) begin
            if (Jump_E == 2'b01)
                PC_Src_E <= 2'b01;  // JAL
            else if (Jump_E == 2'b10)
                PC_Src_E <= 2'b10;  // JALR
            else
                PC_Src_E <= 2'b00;  // No branch
        end
        else if (Branch_E == 3'b001) begin
            // BEQ
            if (Zero_Flag)
                PC_Src_E <= 2'b01;
            else
                PC_Src_E <= 2'b00;
        end
        else if (Branch_E == 3'b010) begin
            // BNE
            if (~Zero_Flag)
                PC_Src_E <= 2'b01;
            else
                PC_Src_E <= 2'b00;
        end
        else begin
            PC_Src_E <= 2'b00;  // Default to sequential PC
        end
    end

endmodule
