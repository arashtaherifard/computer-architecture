module RISC_V(
    input Clk, Rst
);

    // Control signals (synced to submodule port names)
    wire ALU_Src_D, Mem_Write_D, Reg_Write_D, LUI_D, Func_7;
    wire [1:0] Result_Src_D, Jump_D;
    wire [2:0] Imm_Src_D, Branch_D, Func_3, ALU_Control_D;
    wire [6:0] Op_Code;

    // Controller instantiation
    RISC_V_Controller CU(
        .Clk(Clk),
        .Rst(Rst),
        .Op_Code(Op_Code),
        .Func_3(Func_3),
        .Func_7(Func_7),
        .Reg_Write_D(Reg_Write_D),
        .Result_Src_D(Result_Src_D),
        .Mem_Write_D(Mem_Write_D),
        .ALU_Control_D(ALU_Control_D),
        .Jump_D(Jump_D),
        .Branch_D(Branch_D),
        .ALU_Src_D(ALU_Src_D),
        .Imm_Src_D(Imm_Src_D),
        .LUI_D(LUI_D)
    );

    // Datapath instantiation
    RISC_V_Datapath DP(
        .clk(Clk),
        .rst(Rst),
        .Reg_Write_D(Reg_Write_D),
        .Mem_Write_D(Mem_Write_D),
        .Jump_D(Jump_D),
        .Func_3(Func_3),
        .Func_7(Func_7),
        .Branch_D(Branch_D),
        .Imm_Src_D(Imm_Src_D),
        .LUI_D(LUI_D),
        .ALU_Control_D(ALU_Control_D),
        .ALU_Src_D(ALU_Src_D),
        .Result_Src_D(Result_Src_D),
        .Op_Code(Op_Code)
    );

endmodule
