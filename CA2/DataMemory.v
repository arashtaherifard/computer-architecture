module DataMemory #(
    parameter SIZE = 32,
    parameter MEMSIZE = 16384
)(
    input               clk,
    input  [SIZE-1:0]   address,
    input  [SIZE-1:0]   writeData,
    input               memWrite,
    output [SIZE-1:0]   readData
);
    reg [7:0] memory [0:MEMSIZE-1];

    assign readData = {
        memory[address],
        memory[address+1],
        memory[address+2],
        memory[address+3]
    };

    always @(posedge clk) begin
        if (memWrite) begin
            memory[address]     <= writeData[31:24];
            memory[address+1]   <= writeData[23:16];
            memory[address+2]   <= writeData[15:8];
            memory[address+3]   <= writeData[7:0];
        end
    end
endmodule
