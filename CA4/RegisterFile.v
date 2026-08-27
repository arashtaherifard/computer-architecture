module RegisterFile(
    input Clk,
    input Reg_Write,
    input [4:0] Read_Reg_1, Read_Reg_2, Write_Reg,
    input [31:0] Write_Data,
    output reg [31:0] Read_Data_1, Read_Data_2
);

    reg [31:0] Reg_File [0:31];

    // Initialize register x0 to 0
    integer i;
    initial begin
        for (i = 0; i < 32; i = i + 1)
            Reg_File[i] = 32'b0;
    end

    // Write on negative edge of clock if Reg_Write is high and not x0
    always @(negedge Clk) begin
        if (Reg_Write && (Write_Reg != 5'b00000))
            Reg_File[Write_Reg] <= Write_Data;
    end

    // Read on negative edge (or this could be combinational)
    always @(negedge Clk) begin
        Read_Data_1 <= Reg_File[Read_Reg_1];
        Read_Data_2 <= Reg_File[Read_Reg_2];
    end

endmodule
