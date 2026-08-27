module MainController(
    input [6:0] Op_Code,             // Opcode from instruction
    input [2:0] Func_3,              // Function code
    output reg Mem_Write_D,          // Memory write enable
    output reg Reg_Write_D,          // Register write enable
    output reg ALU_Src_D,            // ALU source selection
    output reg LUI_D,                // LUI enable
    output reg [1:0] Result_Src_D,   // Result source
    output reg [1:0] Jump_D,         // Jump control
    output reg [1:0] ALU_Op_D,       // ALU operation control
    output reg [2:0] Branch_D,       // Branch control
    output reg [2:0] Imm_Src_D       // Immediate source
);

    always @(Op_Code or Func_3) begin
        // Default/reset values
        Mem_Write_D   <= 1'b0;
        Reg_Write_D   <= 1'b0;
        ALU_Src_D     <= 1'b0;
        LUI_D         <= 1'b0;
        Result_Src_D  <= 2'b00;
        Jump_D        <= 2'b00;
        ALU_Op_D      <= 2'b00;
        Branch_D      <= 3'b000;
        Imm_Src_D     <= 3'b000;

        if (Op_Code == 7'b0110011) begin
            // R-Type
            ALU_Op_D     <= 2'b10;
            Reg_Write_D  <= 1'b1;
        end
        else if (Op_Code == 7'b0010011) begin
            // I-Type
            ALU_Op_D      <= 2'b11;
            Reg_Write_D   <= 1'b1;
            ALU_Src_D     <= 1'b1;
            Imm_Src_D     <= 3'b000;
            Result_Src_D  <= 2'b00;
        end
        else if (Op_Code == 7'b0100011) begin
            // S-Type
            ALU_Op_D     <= 2'b00;
            Mem_Write_D  <= 1'b1;
            ALU_Src_D    <= 1'b1;
            Imm_Src_D    <= 3'b001;
        end
        else if (Op_Code == 7'b1100011) begin
            // B-Type
            ALU_Op_D    <= 2'b01;
            Imm_Src_D   <= 3'b010;

            if (Func_3 == 3'b000)
                Branch_D <= 3'b001; // BEQ
            else if (Func_3 == 3'b001)
                Branch_D <= 3'b010; // BNE
            else if (Func_3 == 3'b010)
                Branch_D <= 3'b011; // BLT
            else if (Func_3 == 3'b011)
                Branch_D <= 3'b100; // BGE
            else
                Branch_D <= 3'b000;
        end
        else if (Op_Code == 7'b0110111) begin
            // U-Type (LUI)
            Result_Src_D <= 2'b11;
            Imm_Src_D    <= 3'b100;
            Reg_Write_D  <= 1'b1;
            LUI_D        <= 1'b1;
        end
        else if (Op_Code == 7'b1101111) begin
            // J-Type (JAL)
            Result_Src_D <= 2'b10;
            Imm_Src_D    <= 3'b011;
            Jump_D       <= 2'b01;
            Reg_Write_D  <= 1'b1;
        end
        else if (Op_Code == 7'b0000011) begin
            // LW-Type
            ALU_Op_D      <= 2'b00;
            Reg_Write_D   <= 1'b1;
            ALU_Src_D     <= 1'b1;
            Imm_Src_D     <= 3'b000;
            Result_Src_D  <= 2'b01;
        end
        else if (Op_Code == 7'b1100111) begin
            // JALR-Type
            ALU_Op_D      <= 2'b00;
            Reg_Write_D   <= 1'b1;
            ALU_Src_D     <= 1'b1;
            Imm_Src_D     <= 3'b000;
            Jump_D        <= 2'b10;
            Result_Src_D  <= 2'b10;
        end
        else begin
            // Default catch-all
            Mem_Write_D   <= 1'b0;
            Reg_Write_D   <= 1'b0;
            ALU_Src_D     <= 1'b0;
            LUI_D         <= 1'b0;
            Result_Src_D  <= 2'b00;
            Jump_D        <= 2'b00;
            ALU_Op_D      <= 2'b00;
            Branch_D      <= 3'b000;
            Imm_Src_D     <= 3'b000;
        end
    end

endmodule
