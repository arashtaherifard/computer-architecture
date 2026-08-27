module TB();

    reg Clk, Rst;

    // Instantiate the top-level RISC-V module
    RISC_V risc_v(
        .Clk(Clk),
        .Rst(Rst)
    );

    // Clock generation: 10ns period
    always #5 Clk = ~Clk;

    initial begin
        Clk = 1'b0;
        Rst = 1'b1;
        #6 Rst = 1'b0;
        #4000 $stop;
    end

endmodule
