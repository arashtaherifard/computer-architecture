module OPCDecoder (
    input  [6:0] opcode,
    output reg [1:0] resultSrc,
    output reg       memWrite,
    output reg       aluSrc,
    output reg [2:0] immSrc,
    output reg       regWrite,
    output reg [1:0] aluOp,
    output reg       branch,
    output reg [1:0] jump
);
    parameter RType = 7'b0110011, IType1 = 7'b0000011, IType2 = 7'b0010011,
              IType3 = 7'b1100111, SType = 7'b0100011, JType = 7'b1101111,
              BType = 7'b1100011, UType = 7'b0110111;

    always @(*) begin
        case (opcode)
            RType : begin regWrite = 1; aluSrc = 0; memWrite = 0; resultSrc = 2'b00; aluOp = 2'b10; branch = 0; jump = 2'b00; end
            IType1: begin regWrite = 1; aluSrc = 1; memWrite = 0; resultSrc = 2'b01; aluOp = 2'b00; immSrc = 3'b000; branch = 0; jump = 2'b00; end
            IType2: begin regWrite = 1; aluSrc = 1; memWrite = 0; resultSrc = 2'b00; aluOp = 2'b11; immSrc = 3'b000; branch = 0; jump = 2'b00; end
            IType3: begin regWrite = 1; aluSrc = 1; memWrite = 0; resultSrc = 2'b11; aluOp = 2'b00; immSrc = 3'b000; branch = 0; jump = 2'b01; end
            SType : begin regWrite = 0; aluSrc = 1; memWrite = 1; aluOp = 2'b00; immSrc = 3'b001; branch = 0; jump = 2'b00; end
            JType : begin regWrite = 1; resultSrc = 2'b11; memWrite = 0; immSrc = 3'b010; branch = 0; jump = 2'b10; end
            BType : begin regWrite = 0; aluSrc = 0; memWrite = 0; aluOp = 2'b01; immSrc = 3'b011; branch = 1; jump = 2'b00; end
            UType : begin regWrite = 1; resultSrc = 2'b10; memWrite = 0; immSrc = 3'b100; branch = 0; jump = 2'b00; end
        endcase
    end
endmodule
