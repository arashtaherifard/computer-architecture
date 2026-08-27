module HazardUnit(
    input [4:0] RS1_D, RS2_D, RD_E, RD_M, RD_W, RS1_E, RS2_E, // Register addresses
    input [1:0] PC_Src_E,                                     // PC source control
    input Reg_Write_M, Reg_Write_W, Result_Src_0,             // Write and result control signals
    output reg [1:0] Forward_A_E, Forward_B_E,                // Forwarding control outputs
    output Stall_F, Stall_D, Flush_D, Flush_E                 // Stalling and flushing signals
);

    always @(*) begin
        case (1'b1)
            (RS1_E == 5'b00000): Forward_A_E = 2'b00;
            ((RS1_E == RD_M) && Reg_Write_M): Forward_A_E = 2'b10;
            ((RS1_E == RD_W) && Reg_Write_W): Forward_A_E = 2'b01;
            default: Forward_A_E = 2'b00;
        endcase
    end

    always @(*) begin
        case (1'b1)
            (RS2_E == 5'b00000): Forward_B_E = 2'b00;
            ((RS2_E == RD_M) && Reg_Write_M): Forward_B_E = 2'b10;
            ((RS2_E == RD_W) && Reg_Write_W): Forward_B_E = 2'b01;
            default: Forward_B_E = 2'b00;
        endcase
    end

    wire Lw_Stall;
    assign Lw_Stall = (((RS1_D == RD_E) || (RS2_D == RD_E)) && Result_Src_0) ? 1'b1 : 1'b0;

    assign Stall_F = Lw_Stall;
    assign Stall_D = Lw_Stall;

    assign Flush_D = (PC_Src_E != 2'b00) ? 1'b1 : 1'b0;
    assign Flush_E = Lw_Stall || (PC_Src_E != 2'b00);

endmodule
