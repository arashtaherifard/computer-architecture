module PC #(
    parameter SIZE = 32
)(
    input               clk,
    input               rst,
    input  [SIZE-1:0]   pcIn,
    output [SIZE-1:0]   pcOut
);
    reg [SIZE-1:0] pc;

    always @(posedge clk or posedge rst) begin
        if (rst) pc <= 0;
        else     pc <= pcIn;
    end

    assign pcOut = pc;
endmodule
