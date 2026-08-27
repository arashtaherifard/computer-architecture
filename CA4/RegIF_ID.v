module RegIF_ID(
    input Clk, Rst, Clr, En,
    input [31:0] Instr_F, PC_F, PC_Plus_4_F,
    output reg [31:0] Instr_D, PC_D, PC_Plus_4_D
);
    reg [1:0] Control_Code;

    always @(posedge Clk or posedge Rst) begin
        if (Rst)
            Control_Code = 2'b10; // reset
        else if (Clr)
            Control_Code = 2'b10; // clear (same as reset)
        else if (En)
            Control_Code = 2'b01; // enable
        else
            Control_Code = 2'b00; // no write

        case (Control_Code)
            2'b10: begin // reset or clear
                Instr_D      <= 32'b0;
                PC_D         <= 32'b0;
                PC_Plus_4_D  <= 32'b0;
            end
            2'b01: begin // normal update
                Instr_D      <= Instr_F;
                PC_D         <= PC_F;
                PC_Plus_4_D  <= PC_Plus_4_F;
            end
            default: begin
                // No update (stall) ? do nothing
            end
        endcase
    end

endmodule
