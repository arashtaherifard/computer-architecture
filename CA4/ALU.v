module ALU(
    input [2:0] ALU_Op_Code,
    input [31:0] ALU_In1, ALU_In2,
    output zero,
    output reg signed [31:0] ALU_Out
);

    always @(ALU_In1 or ALU_In2 or ALU_Op_Code) begin
        if (ALU_Op_Code == 3'b000) begin
            ALU_Out = ALU_In1 + ALU_In2;  // ADD
        end
        else if (ALU_Op_Code == 3'b001) begin
            ALU_Out = ALU_In1 - ALU_In2;  // SUB
        end
        else if (ALU_Op_Code == 3'b010) begin
            ALU_Out = ALU_In1 & ALU_In2;  // AND
        end
        else if (ALU_Op_Code == 3'b011) begin
            ALU_Out = ALU_In1 | ALU_In2;  // OR
        end
        else if (ALU_Op_Code == 3'b101) begin
            ALU_Out = ($signed(ALU_In1) < $signed(ALU_In2)) ? 32'd1 : 32'd0;  // SLT
        end
        else if (ALU_Op_Code == 3'b100) begin
            ALU_Out = ALU_In1 ^ ALU_In2;  // XOR
        end
        else begin
            ALU_Out = {31{1'bz}};  // default
        end
    end

    assign zero = (~|ALU_Out);

endmodule
