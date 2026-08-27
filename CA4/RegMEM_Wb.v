module RegMEM_WB(
    input Clk, Rst, Reg_Write_M,
    input [1:0] Result_Src_M,
    input [4:0] RD_M,
    input [31:0] ALU_Result_M, RD_Mem, PC_Plus_4_M, Ext_Imm_M,
    output reg Reg_Write_W,
    output reg [1:0] Result_Src_W,
    output reg [4:0] RD_W,
    output reg [31:0] ALU_Result_W, RD_WB, PC_Plus_4_W, Ext_Imm_W
);

    reg Control_Code;

    always @(posedge Clk or posedge Rst) begin
        if (Rst)
            Control_Code = 1'b1;
        else
            Control_Code = 1'b0;

        case (Control_Code)
            1'b1: begin // Reset condition
                Reg_Write_W   <= 1'b0;
                ALU_Result_W  <= 32'b0;
                PC_Plus_4_W   <= 32'b0;
                RD_WB         <= 32'b0;
                RD_W          <= 5'b0;
                Result_Src_W  <= 2'b00;
                Ext_Imm_W     <= 32'b0;
            end

            1'b0: begin // Normal operation
                Reg_Write_W   <= Reg_Write_M;
                ALU_Result_W  <= ALU_Result_M;
                PC_Plus_4_W   <= PC_Plus_4_M;
                RD_WB         <= RD_Mem;
                RD_W          <= RD_M;
                Result_Src_W  <= Result_Src_M;
                Ext_Imm_W     <= Ext_Imm_M;
            end
        endcase
    end

endmodule
