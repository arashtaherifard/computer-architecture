module Register(
    input [31:0] In_Data,
    input Clk, Rst, En,
    output reg [31:0] Out_Data
);

    reg [1:0] Control;

    always @(posedge Clk or posedge Rst) begin
        if (Rst)
            Control <= 2'b10;  // Reset has highest priority
        else
            Control <= {1'b0, En};  // Only enable matters if not reset
    end

    always @(posedge Clk) begin
        case (Control)
            2'b10: Out_Data <= 32'b0;    // Reset
            2'b01: Out_Data <= In_Data; // Enabled: load input
            default: Out_Data <= Out_Data; // Hold value (no change)
        endcase
    end

endmodule
