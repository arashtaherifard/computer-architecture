`timescale 1ns/1ns

module TB();

    reg clk = 0, rst = 1;
    Processor UUT(.clk(clk), .rst(rst));

    always begin
        #1000 clk = ~clk;
    end

    initial begin
	clk = 0;
	forever #5 clk = ~ clk;
	end
	initial begin
        rst = 1;
	#20 rst = 0;
	# 1000 $stop;
    end
endmodule
