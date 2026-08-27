module RISC_V_Datapath (
    input clk, rst,
    input Reg_Write_D, Mem_Write_D, ALU_Src_D, LUI_D,
    input [1:0] Result_Src_D, Jump_D,
    input [2:0] ALU_Control_D, Branch_D, Imm_Src_D,
    output [6:0] Op_Code,
    output [2:0] Func_3,
    output Func_7
);

    wire Reg_Write_E, Reg_Write_M, Reg_Write_W;
    wire Mem_Write_E, Mem_Write_M;
    wire LUI_E, LUI_M;
    wire ALU_Src_E;
    wire Flush_E, Flush_D, Stall_D, Stall_F;
    wire Zero;
    wire [1:0] Result_Src_E, Result_Src_M, Result_Src_W;
    wire [1:0] Jump_E, PC_Src_E;
    wire [1:0] Forward_A_E, Forward_B_E;
    wire [2:0] ALU_Control_E, Branch_E;
    wire [4:0] RS1_D, RS2_D, RD_D, RS1_E, RS2_E, RD_E, RD_M, RD_W;
    wire [31:0] ALU_Result_E, ALU_Result_M, ALU_Result_W;
    wire [31:0] Write_Data_E, Write_Data_M;
    wire [31:0] PC_E, PC_D, PC_F, PC_Plus_4_E, PC_Plus_4_D, PC_Plus_4_F, PC_Plus_4_M, PC_Plus_4_W;
    wire [31:0] Ext_Imm_E, Ext_Imm_D, Ext_Imm_M, Ext_Imm_W;
    wire [31:0] RD1_D, RD2_D, RD1_E, RD2_E;
    wire [31:0] RD_MEM, RD_WB;
    wire [31:0] Result_W;
    wire [31:0] Instr_F, Instr_D;
    wire [31:0] PC_Target_E, PC_F_Prime;
    wire [31:0] Src_A_E, Src_B_E;
    wire [31:0] LUI_Mux_Out, Dummy; // Dummy for unused inputs

    // Instruction Decode fields
    assign Op_Code = Instr_D[6:0];
    assign Func_3  = Instr_D[14:12];
    assign Func_7  = Instr_D[30];
    assign RD_D    = Instr_D[11:7];
    assign RS1_D   = Instr_D[19:15];
    assign RS2_D   = Instr_D[24:20];

    // -------------------- Fetch Stage --------------------
    Adder PC_Adder (
        .in1(PC_F), .in2(32'd4), .sum(PC_Plus_4_F)
    );

    Register PC_Reg (
        .In_Data(PC_F_Prime), .Clk(clk), .Rst(rst), .En(~Stall_F), .Out_Data(PC_F)
    );

    InstructionMemory IMEM (
        .PC(PC_F), .Instruction(Instr_F)
    );

    Mux4to1 PC_Mux (
        .Sel(PC_Src_E),
        .In_A(PC_Plus_4_F), .In_B(PC_Target_E), .In_C(ALU_Result_E), .In_D(32'b0),
        .Out_W(PC_F_Prime)
    );

    RegIF_ID REG_IF_ID (
        .Clk(clk), .Rst(rst), .En(~Stall_D), .Clr(Flush_D),
        .Instr_F(Instr_F), .Instr_D(Instr_D),
        .PC_F(PC_F), .PC_D(PC_D),
        .PC_Plus_4_F(PC_Plus_4_F), .PC_Plus_4_D(PC_Plus_4_D)
    );

    // -------------------- Decode Stage --------------------
    RegisterFile RF (
        .Clk(clk),
        .Reg_Write(Reg_Write_W),
        .Read_Reg_1(RS1_D), .Read_Reg_2(RS2_D),
        .Write_Reg(RD_W),
        .Write_Data(Result_W),
        .Read_Data_1(RD1_D), .Read_Data_2(RD2_D)
    );

    ImmExtension IMM_EXT (
        .Imm_Src(Imm_Src_D),
        .Imm_Data(Instr_D[31:7]),
        .Imm_Out(Ext_Imm_D)
    );

    RegID_EX REG_ID_EX (
        .Clk(clk), .Rst(rst), .Clr(Flush_E),
        .ALU_Src_D(ALU_Src_D), .ALU_Src_E(ALU_Src_E),
        .LUI_D(LUI_D), .LUI_E(LUI_E),
        .Reg_Write_D(Reg_Write_D), .Reg_Write_E(Reg_Write_E),
        .Mem_Write_D(Mem_Write_D), .Mem_Write_E(Mem_Write_E),
        .RD1_D(RD1_D), .RD1_E(RD1_E),
        .RD2_D(RD2_D), .RD2_E(RD2_E),
        .PC_D(PC_D), .PC_E(PC_E),
        .PC_Plus_4_D(PC_Plus_4_D), .PC_Plus_4_E(PC_Plus_4_E),
        .Ext_Imm_D(Ext_Imm_D), .Ext_Imm_E(Ext_Imm_E),
        .RS1_D(RS1_D), .RS1_E(RS1_E),
        .RS2_D(RS2_D), .RS2_E(RS2_E),
        .RD_D(RD_D), .RD_E(RD_E),
        .Branch_D(Branch_D), .Branch_E(Branch_E),
        .ALU_Control_D(ALU_Control_D), .ALU_Control_E(ALU_Control_E),
        .Jump_D(Jump_D), .Jump_E(Jump_E),
        .Result_Src_D(Result_Src_D), .Result_Src_E(Result_Src_E)
    );

    // -------------------- Execute Stage --------------------
    Mux4to1 FORWARD_A (
        .Sel(Forward_A_E),
        .In_A(RD1_E), .In_B(Result_W), .In_C(LUI_Mux_Out), .In_D(32'b0),
        .Out_W(Src_A_E)
    );

    Mux4to1 FORWARD_B (
        .Sel(Forward_B_E),
        .In_A(RD2_E), .In_B(Result_W), .In_C(LUI_Mux_Out), .In_D(32'b0),
        .Out_W(Write_Data_E)
    );

    Mux2to1 SRC_B_MUX (
        .Sel(ALU_Src_E),
        .In_A(Write_Data_E), .In_B(Ext_Imm_E),
        .Out_W(Src_B_E)
    );

    Adder PC_Target_Adder (
        .in1(PC_E), .in2(Ext_Imm_E), .sum(PC_Target_E)
    );

    ALU ALU_UNIT (
        .ALU_Op_Code(ALU_Control_E),
        .ALU_In1(Src_A_E), .ALU_In2(Src_B_E),
        .zero(Zero), .ALU_Out(ALU_Result_E)
    );

    RegEX_MEM REG_EX_MEM (
        .Clk(clk), .Rst(rst),
        .Mem_Write_E(Mem_Write_E), .Mem_Write_M(Mem_Write_M),
        .Reg_Write_E(Reg_Write_E), .Reg_Write_M(Reg_Write_M),
        .LUI_E(LUI_E), .LUI_M(LUI_M),
        .Result_Src_E(Result_Src_E), .Result_Src_M(Result_Src_M),
        .RD_E(RD_E), .RD_M(RD_M),
        .ALU_Result_E(ALU_Result_E), .ALU_Result_M(ALU_Result_M),
        .Write_Data_E(Write_Data_E), .Write_Data_M(Write_Data_M),
        .PC_Plus_4_E(PC_Plus_4_E), .PC_Plus_4_M(PC_Plus_4_M),
        .Ext_Imm_E(Ext_Imm_E), .Ext_Imm_M(Ext_Imm_M)
    );

    // -------------------- Memory Stage --------------------
    DataMemory DMEM (
        .Mem_Adr(ALU_Result_M), .Write_Data(Write_Data_M),
        .Mem_Write(Mem_Write_M), .Clk(clk),
        .Read_Data(RD_MEM)
    );

    Mux2to1 LUI_Mux (
        .Sel(LUI_M),
        .In_A(ALU_Result_M), .In_B(Ext_Imm_M),
        .Out_W(LUI_Mux_Out)
    );

    RegMEM_WB REG_MEM_WB (
        .Clk(clk), .Rst(rst),
        .Reg_Write_M(Reg_Write_M), .Reg_Write_W(Reg_Write_W),
        .Result_Src_M(Result_Src_M), .Result_Src_W(Result_Src_W),
        .RD_M(RD_M), .RD_W(RD_W),
        .ALU_Result_M(ALU_Result_M), .ALU_Result_W(ALU_Result_W),
        .RD_Mem(RD_MEM), .RD_WB(RD_WB),
        .PC_Plus_4_M(PC_Plus_4_M), .PC_Plus_4_W(PC_Plus_4_W),
        .Ext_Imm_M(Ext_Imm_M), .Ext_Imm_W(Ext_Imm_W)
    );

    // -------------------- Writeback Stage --------------------
    Mux4to1 RESULT_Mux (
        .Sel(Result_Src_W),
        .In_A(ALU_Result_W), .In_B(RD_WB),
        .In_C(PC_Plus_4_W), .In_D(Ext_Imm_W),
        .Out_W(Result_W)
    );

    // -------------------- Hazard & Branch --------------------
    HazardUnit HAZARD_UNIT (
        .RS1_D(RS1_D), .RS2_D(RS2_D),
        .RD_E(RD_E), .RD_M(RD_M), .RD_W(RD_W),
        .RS1_E(RS1_E), .RS2_E(RS2_E),
        .PC_Src_E(PC_Src_E), .Reg_Write_M(Reg_Write_M),
        .Reg_Write_W(Reg_Write_W), .Result_Src_0(Result_Src_E[0]),
        .Forward_A_E(Forward_A_E), .Forward_B_E(Forward_B_E),
        .Stall_F(Stall_F), .Stall_D(Stall_D),
        .Flush_D(Flush_D), .Flush_E(Flush_E)
    );

    BranchController BRANCH_CTRL (
        .Branch_E(Branch_E), .Jump_E(Jump_E),
        .Zero_Flag(Zero), .PC_Src_E(PC_Src_E)
    );

endmodule
