module BranchController (
    input  [1:0] jump,
    input        branch,
    input        zero,
    input        sign,
    input  [2:0] funct3,
    output reg [1:0] pcSrc
);
    parameter BEQ = 3'b000,
              BNE = 3'b001;

    always @(*) begin
        if (branch) begin
            case (funct3)
                BEQ: pcSrc = zero ? 2'b01 : 2'b00;
                BNE: pcSrc = ~zero ? 2'b01 : 2'b00;
                default: pcSrc = 2'b00;
            endcase
        end else begin
            if (jump == 2'b01) pcSrc = 2'b11;
            else if (jump == 2'b10) pcSrc = 2'b01;
            else pcSrc = 2'b00;
        end
    end
endmodule
