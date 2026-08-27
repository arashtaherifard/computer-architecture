module RegEX_MEM(
    input Clk, Rst,                             // Clock and reset
    input Mem_Write_E, Reg_Write_E, LUI_E,      // Control signals from EX stage
    input [1:0] Result_Src_E,                   // Result source
    input [4:0] RD_E,                           // Destination register
    input [31:0] ALU_Result_E, Write_Data_E,
    input [31:0] PC_Plus_4_E, Ext_Imm_E,        // Data inputs

    output reg Mem_Write_M, Reg_Write_M, LUI_M, // Control signals to MEM stage
    output reg [1:0] Result_Src_M,              // Result source
    output reg [4:0] RD_M,                      // Destination register
    output reg [31:0] ALU_Result_M, Write_Data_M,
    output reg [31:0] PC_Plus_4_M, Ext_Imm_M    // Data outputs
);

    always @(posedge Clk or posedge Rst) begin
        if (Rst) begin
            // Clear all outputs on reset
            Mem_Write_M   <= 1'b0;
            Reg_Write_M   <= 1'b0;
            LUI_M         <= 1'b0;
            Result_Src_M  <= 2'b00;
            RD_M          <= 5'b00000;
            ALU_Result_M  <= 32'b0;
            Write_Data_M  <= 32'b0;
            PC_Plus_4_M   <= 32'b0;
            Ext_Imm_M     <= 32'b0;
        end else begin
            // Transfer values from EX stage to MEM stage
            Mem_Write_M   <= Mem_Write_E;
            Reg_Write_M   <= Reg_Write_E;
            LUI_M         <= LUI_E;
            Result_Src_M  <= Result_Src_E;
            RD_M          <= RD_E;
            ALU_Result_M  <= ALU_Result_E;
            Write_Data_M  <= Write_Data_E;
            PC_Plus_4_M   <= PC_Plus_4_E;
            Ext_Imm_M     <= Ext_Imm_E;
        end
    end

endmodule
