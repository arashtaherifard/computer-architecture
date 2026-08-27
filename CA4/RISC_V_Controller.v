module RISC_V_Controller(
    input [6:0] Op_Code,
    input [2:0] Func_3,
    input Clk, Rst, Func_7,
    output ALU_Src_D, Mem_Write_D, Reg_Write_D, LUI_D,
    output [1:0] Result_Src_D, Jump_D,
    output [2:0] ALU_Control_D, Imm_Src_D, Branch_D
);

    wire [1:0] ALU_Op;

    MainController maindecoder(
        .Op_Code(Op_Code),
        .Func_3(Func_3),
        .Reg_Write_D(Reg_Write_D),
        .Result_Src_D(Result_Src_D),
        .Mem_Write_D(Mem_Write_D),
        .Jump_D(Jump_D),
        .Branch_D(Branch_D),
        .ALU_Op_D(ALU_Op),
        .ALU_Src_D(ALU_Src_D),
        .Imm_Src_D(Imm_Src_D),
        .LUI_D(LUI_D)
    );

    ALU_Controller ALUdecoder(
        .func_3(Func_3),
        .func_7(Func_7),
        .ALU_Op(ALU_Op),
        .ALU_Control(ALU_Control_D)
    );

endmodule
