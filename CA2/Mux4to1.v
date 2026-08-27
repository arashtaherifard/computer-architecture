module Mux4to1 #(
    parameter WIDTH = 32
)(
    input  [WIDTH-1:0] A,
    input  [WIDTH-1:0] B,
    input  [WIDTH-1:0] C,
    input  [WIDTH-1:0] D,
    input  [1:0]       select,
    output [WIDTH-1:0] w
);
    assign w = (select == 2'b00) ? A :
               (select == 2'b01) ? B :
               (select == 2'b10) ? C :
               (select == 2'b11) ? D : {WIDTH{1'bz}};
endmodule
