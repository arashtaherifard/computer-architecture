module Processor (
    input clk,
    input rst
);
    parameter SIZE = 32;
    wire sign, zero;
    wire [SIZE-1:0] instruction;
    wire [1:0] pcSrc;
    wire [2:0] aluFunc;
    wire [1:0] resultSrc;
    wire [2:0] immSrc;
    wire memWrite, regWrite, aluSrc;

    Datapath datapath (
        .registerFileWE(regWrite),
        .dataMemoryWE(memWrite),
        .aluSource(aluSrc),
        .pcSource(pcSrc),
        .wdSource(resultSrc),
        .aluControl(aluFunc),
        .immSrc(immSrc),
        .clk(clk),
        .rst(rst),
        .sign(sign),
        .zero(zero),
        .instruction(instruction)
    );

    Controller controller (
        .zero(zero),
        .sign(sign),
        .instruction(instruction),
        .pcSrc(pcSrc),
        .aluFunc(aluFunc),
        .resultSrc(resultSrc),
        .memWrite(memWrite),
        .aluSrc(aluSrc),
        .immSrc(immSrc),
        .regWrite(regWrite)
    );
endmodule
