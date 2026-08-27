module ALU_Controller(
    input [2:0] func_3,
    input       func_7,
    input [1:0] ALU_Op,
    output reg [2:0] ALU_Control
);

    always @(ALU_Op or func_3 or func_7) begin
        if (ALU_Op == 2'b00) begin
            // S-Type (e.g., load/store): just do ADD
            ALU_Control <= 3'b000;
        end
        else if (ALU_Op == 2'b01) begin
            // B-Type (e.g., BEQ): use SUB
            ALU_Control <= 3'b001;
        end
        else if (ALU_Op == 2'b10) begin
            // R-Type instructions
            if (func_3 == 3'b000 && func_7 == 1'b0)
                ALU_Control <= 3'b000;  // ADD
            else if (func_3 == 3'b000 && func_7 == 1'b1)
                ALU_Control <= 3'b001;  // SUB
            else if (func_3 == 3'b111)
                ALU_Control <= 3'b010;  // AND
            else if (func_3 == 3'b110)
                ALU_Control <= 3'b011;  // OR
            else if (func_3 == 3'b010)
                ALU_Control <= 3'b101;  // SLT
            else
                ALU_Control <= 3'bzzz;
        end
        else if (ALU_Op == 2'b11) begin
            // I-Type instructions
            if (func_3 == 3'b000)
                ALU_Control <= 3'b000;  // ADD
            else if (func_3 == 3'b100)
                ALU_Control <= 3'b100;  // XOR
            else if (func_3 == 3'b110)
                ALU_Control <= 3'b011;  // OR
            else if (func_3 == 3'b010)
                ALU_Control <= 3'b101;  // SLT
            else
                ALU_Control <= 3'bzzz;
        end
        else begin
            ALU_Control <= 3'b000;  // default: ADD
        end
    end

endmodule
