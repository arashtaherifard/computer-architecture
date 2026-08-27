`timescale 1ns/1ns

module Adder #(
    parameter SIZE = 32
)(
    input  [SIZE-1:0] A,
    input  [SIZE-1:0] B,
    output [SIZE-1:0] W
);
    assign W = A + B;
endmodule