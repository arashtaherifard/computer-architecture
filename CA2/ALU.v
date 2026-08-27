`timescale 1ns/1ns

module ALU #(
    parameter SIZE = 32
)(
    input  [SIZE-1:0] A,
    input  [SIZE-1:0] B,
    input  [2:0] ALUControl,
    output reg [SIZE-1:0] result,
    output zero,
    output sign
);

    assign zero = ~(|result);
    assign sign = result[SIZE-1];

    always @(*) begin
        case (ALUControl)
            3'b000: result = A + B;
            3'b001: result = A - B;
            3'b010: result = A & B;
            3'b011: result = A | B;
            3'b100: result = (A < B) ? {{(SIZE-1){1'b0}}, 1'b1} : {SIZE{1'b0}};
            default: result = {SIZE{1'b0}};
        endcase
    end

endmodule
