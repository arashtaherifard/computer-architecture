module ImmediateExtend #(
    parameter SIZE      = 32,
    parameter SRCSIZE   = 3
)(
    input  [SRCSIZE-1:0]      immSrc,
    input  [SIZE-1:7]         instruction,
    output reg [SIZE-1:0]     immOut
);

    // Immediate format types
    parameter ITYPE = 3'b000,
              STYPE = 3'b001,
              JTYPE = 3'b010,
              BTYPE = 3'b011,
              UTYPE = 3'b100;

    always @(*) begin
        immOut = {SIZE{1'b0}};
        case (immSrc)
            ITYPE: immOut = {{20{instruction[31]}}, instruction[31:20]};
            STYPE: immOut = {{20{instruction[31]}}, instruction[31:25], instruction[11:7]};
            JTYPE: immOut = {{11{instruction[31]}}, instruction[31], instruction[19:12], instruction[20], instruction[30:21], 1'b0};
            BTYPE: immOut = {{19{instruction[31]}}, instruction[31], instruction[7], instruction[30:25], instruction[11:8], 1'b0};
            UTYPE: immOut = {instruction[31:12], 12'b0};
        endcase
    end

endmodule
