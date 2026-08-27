module InstructionMemory(
    input [31:0] PC,                  // Program counter
    output [31:0] Instruction         // Fetched instruction
);

    reg [7:0] Instruction_Memory [0:(1 << 16) - 1]; // 64KB instruction memory

    wire [31:0] Adr;
    assign Adr = {PC[31:2], 2'b00}; // Word-aligned address

    initial $readmemb("instructions.mem", Instruction_Memory);

    assign Instruction = {Instruction_Memory[Adr], Instruction_Memory[Adr + 1], 
                          Instruction_Memory[Adr + 2], Instruction_Memory[Adr + 3]};

endmodule
