module Mux2to1 #(
    parameter WIDTH = 32
)(
    input  [WIDTH-1:0] A,
    input  [WIDTH-1:0] B,
    input              select,
    output [WIDTH-1:0] w
);
    assign w = select ? B : A;
endmodule
