`timescale 1ns / 1ps

module tb_counter;
    reg clk = 0;
    reg rst = 1;
    wire [3:0] q;

    counter uut (.clk(clk), .rst(rst), .q(q));

    always #5 clk = ~clk;

    initial begin
        $dumpfile("build/tb_counter.vcd");
        $dumpvars(0, tb_counter);

        #12 rst = 0;
        #100;
        $display("final 1 = %0d", q);
        $finish;
    end
endmodule
