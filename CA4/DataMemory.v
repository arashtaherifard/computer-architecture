module DataMemory(
    input [31:0] Mem_Adr,        // Memory address
    input [31:0] Write_Data,     // Data to be written
    input Mem_Write,             // Write enable signal
    input Clk,                   // Clock signal
    output [31:0] Read_Data      // Data read from memory
);

    reg [7:0] Data_Memory [0:(1 << 16) - 1]; // 64KB

    wire [31:0] Adr;
    assign Adr = {Mem_Adr[31:2], 2'b00};  // Word-aligned address

    initial $readmemb("data.mem", Data_Memory, 200);

    always @(posedge Clk) begin
        if (Mem_Write) begin
            Data_Memory[Adr]     <= Write_Data[7:0];
            Data_Memory[Adr + 1] <= Write_Data[15:8];
            Data_Memory[Adr + 2] <= Write_Data[23:16];
            Data_Memory[Adr + 3] <= Write_Data[31:24];
        end
    end

    assign Read_Data = {Data_Memory[Adr + 3], Data_Memory[Adr + 2],
                        Data_Memory[Adr + 1], Data_Memory[Adr]};

endmodule
