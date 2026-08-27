module RegisterFile #(
    parameter SIZE = 32,
    parameter ADDRESSSIZE = 5
)(
    input clk,
    input rst,
    input  [ADDRESSSIZE-1:0] readRegister1,
    input  [ADDRESSSIZE-1:0] readRegister2,
    input  [ADDRESSSIZE-1:0] writeRegister,
    input  [SIZE-1:0]        writeData,
    input                   regWrite,
    output [SIZE-1:0]       readData1,
    output [SIZE-1:0]       readData2
);

    reg [SIZE-1:0] registers [0:SIZE-1];
    integer i;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < SIZE; i = i + 1)
                registers[i] <= {SIZE{1'b0}};
        end else if (regWrite && (writeRegister != 0)) begin
            registers[writeRegister] <= writeData;
        end
    end

    assign readData1 = registers[readRegister1];
    assign readData2 = registers[readRegister2];

endmodule
