module Controller (
    input        zero,
    input        sign,
    input [31:0] instruction,
    output [1:0] pcSrc,
    output [2:0] aluFunc,
    output [1:0] resultSrc,
    output       memWrite,
    output       aluSrc,
    output [2:0] immSrc,
    output       regWrite
);
    wire [1:0] aluOp;
    wire       branch;
    wire [1:0] jump;

    ALUController aluController (
        .aluOp(aluOp),
        .funct3(instruction[14:12]),
        .funct7(instruction[31:25]),
        .aluFunc(aluFunc)
    );

    OPCDecoder decoder (
        .opcode(instruction[6:0]),
        .resultSrc(resultSrc),
        .memWrite(memWrite),
        .aluSrc(aluSrc),
        .immSrc(immSrc),
        .regWrite(regWrite),
        .aluOp(aluOp),
        .branch(branch),
        .jump(jump)
    );

    BranchController branchController (
        .jump(jump),
        .branch(branch),
        .zero(zero),
        .sign(sign),
        .funct3(instruction[14:12]),
        .pcSrc(pcSrc)
    );
endmodule
