module ImmExtension(
    input [2:0] Imm_Src,        // Immediate source type
    input [24:0] Imm_Data,      // Input immediate data
    output reg [31:0] Imm_Out   // Extended immediate output
);

    always @(Imm_Src or Imm_Data) begin
        if (Imm_Src == 3'b000) begin
            // I-Type
            Imm_Out <= {{20{Imm_Data[24]}}, Imm_Data[24:13]};
        end
        else if (Imm_Src == 3'b001) begin
            // S-Type
            Imm_Out <= {{20{Imm_Data[24]}}, Imm_Data[24:18], Imm_Data[4:0]};
        end
        else if (Imm_Src == 3'b010) begin
            // B-Type
            Imm_Out <= {{20{Imm_Data[24]}}, Imm_Data[0], Imm_Data[23:18], Imm_Data[4:1], 1'b0};
        end
        else if (Imm_Src == 3'b011) begin
            // J-Type
            Imm_Out <= {{12{Imm_Data[24]}}, Imm_Data[12:5], Imm_Data[13], Imm_Data[23:14], 1'b0};
        end
        else if (Imm_Src == 3'b100) begin
            // U-Type
            Imm_Out <= {Imm_Data[24:5], {12{1'b0}}};
        end
        else begin
            Imm_Out <= 32'b0; // Default
        end
    end

endmodule
