module InstructionMemory #(
    parameter SIZE = 8,
    parameter MEMSIZE = 16384
)(
    input  [31:0] address,
    output [31:0] readData
);
    reg [SIZE-1:0] memory [0:MEMSIZE-1];
    assign readData = {memory[address], memory[address+1], memory[address+2], memory[address+3]};
    initial $readmemb("findMax.mem", memory);
endmodule
