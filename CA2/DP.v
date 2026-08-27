module Datapath #(
    parameter SIZE = 32
)(
    input               registerFileWE,
    input               dataMemoryWE,
    input               aluSource,
    input  [1:0]        pcSource,
    input  [1:0]        wdSource,
    input  [2:0]        aluControl,
    input  [2:0]        immSrc,
    input               clk,
    input               rst,
    output              sign,
    output              zero,
    output [SIZE-1:0]   instruction
);
    wire [SIZE-1:0] pc, instMemOut, r1, r2, aluInB, aluOut, dataMemOut, wd, immExt, pcIn, pcPlus4, pcPlusImm;

    PC pcModule (.clk(clk), .rst(rst), .pcIn(pcIn), .pcOut(pc));
    InstructionMemory instMem (.address(pc), .readData(instMemOut));
    assign instruction = instMemOut;

    RegisterFile rf (
        .clk(clk), .rst(rst),
        .readRegister1(instMemOut[19:15]),
        .readRegister2(instMemOut[24:20]),
        .writeRegister(instMemOut[11:7]),
        .writeData(wd),
        .regWrite(registerFileWE),
        .readData1(r1), .readData2(r2)
    );

    ALU alu (
        .A(r1), .B(aluInB),
        .ALUControl(aluControl),
        .result(aluOut), .zero(zero), .sign(sign)
    );

    Mux2to1 #(SIZE) aluSrcMux (.A(r2), .B(immExt), .select(aluSource), .w(aluInB));
    DataMemory dataMem (.clk(clk), .address(aluOut), .writeData(r2), .memWrite(dataMemoryWE), .readData(dataMemOut));

    Mux4to1 #(SIZE) wdMux (.A(aluOut), .B(dataMemOut), .C(immExt), .D(pcPlus4), .select(wdSource), .w(wd));
    Mux4to1 #(SIZE) pcMux (.A(pcPlus4), .B(pcPlusImm), .C(wd), .D(aluOut), .select(pcSource), .w(pcIn));

    ImmediateExtend immExtender (.immSrc(immSrc), .instruction(instMemOut[31:7]), .immOut(immExt));
    Adder add4 (.A(pc), .B(32'd4), .W(pcPlus4));
    Adder addImm (.A(pc), .B(immExt), .W(pcPlusImm));
endmodule
