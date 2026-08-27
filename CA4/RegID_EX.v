module RegID_EX(
    input Clk, Rst, Clr,
    input ALU_Src_D, LUI_D, Reg_Write_D, Mem_Write_D,
    input [31:0] RD1_D, RD2_D, PC_D,
    input [31:0] PC_Plus_4_D, Ext_Imm_D,
    input [4:0] RS1_D, RS2_D, RD_D,
    input [2:0] Branch_D, ALU_Control_D,
    input [1:0] Jump_D, Result_Src_D,

    output reg ALU_Src_E, LUI_E, Reg_Write_E, Mem_Write_E,
    output reg [31:0] RD1_E, RD2_E, PC_E,
    output reg [31:0] PC_Plus_4_E, Ext_Imm_E,
    output reg [4:0] RS1_E, RS2_E, RD_E,
    output reg [2:0] Branch_E, ALU_Control_E,
    output reg [1:0] Jump_E, Result_Src_E
);

    always @(posedge Clk or posedge Rst) begin
        if (Rst || Clr) begin
            // Reset or clear: flush pipeline register
            Reg_Write_E   <= 1'b0;
            Mem_Write_E   <= 1'b0;
            ALU_Control_E <= 3'b000;
            RD1_E         <= 32'b0;
            RD2_E         <= 32'b0;
            PC_E          <= 32'b0;
            PC_Plus_4_E   <= 32'b0;
            Ext_Imm_E     <= 32'b0;
            RS1_E         <= 5'b00000;
            RS2_E         <= 5'b00000;
            RD_E          <= 5'b00000;
            Branch_E      <= 3'b000;
            Jump_E        <= 2'b00;
            ALU_Src_E     <= 1'b0;
            Result_Src_E  <= 2'b00;
            LUI_E         <= 1'b0;
        end else begin
            // Normal pipeline register update
            Reg_Write_E   <= Reg_Write_D;
            Mem_Write_E   <= Mem_Write_D;
            ALU_Control_E <= ALU_Control_D;
            RD1_E         <= RD1_D;
            RD2_E         <= RD2_D;
            PC_E          <= PC_D;
            PC_Plus_4_E   <= PC_Plus_4_D;
            Ext_Imm_E     <= Ext_Imm_D;
            RS1_E         <= RS1_D;
            RS2_E         <= RS2_D;
            RD_E          <= RD_D;
            Branch_E      <= Branch_D;
            Jump_E        <= Jump_D;
            ALU_Src_E     <= ALU_Src_D;
            Result_Src_E  <= Result_Src_D;
            LUI_E         <= LUI_D;
        end
    end

endmodule
