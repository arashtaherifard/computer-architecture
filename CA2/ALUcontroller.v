module ALUController (
    input  [1:0] aluOp,
    input  [2:0] funct3,
    input  [6:0] funct7,
    output reg [2:0] aluFunc
);
    parameter FUNC1 = 0,
              FUNC2 = 1,
              FUNC3 = 2,
              FUNC4 = 3;

    always @(*) begin
        case (aluOp)
            FUNC1 : aluFunc = 3'b000;
            FUNC2 : aluFunc = 3'b001;
            FUNC3 : begin
                if (funct7 == 7'b0000000 && funct3 == 3'b000) aluFunc = 3'b000;
                else if (funct7 == 7'b0100000 && funct3 == 3'b000) aluFunc = 3'b001;
                else if (funct7 == 7'b0000000 && funct3 == 3'b111) aluFunc = 3'b010;
                else if (funct7 == 7'b0000000 && funct3 == 3'b110) aluFunc = 3'b011;
                else if (funct7 == 7'b0000000 && funct3 == 3'b010) aluFunc = 3'b100;
            end
            FUNC4 : begin
                if (funct3 == 3'b000) aluFunc = 3'b000;
                else if (funct3 == 3'b110) aluFunc = 3'b011;
                else if (funct3 == 3'b010) aluFunc = 3'b100;
            end
            default : aluFunc = 3'b000;
        endcase
    end
endmodule
