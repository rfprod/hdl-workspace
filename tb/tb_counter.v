`timescale 1ns / 1ps

module tb_counter;
    reg clk = 0;
    reg rst = 1;
    wire [3:0] q;

    integer errors = 0;
    integer cycle  = 0;
    reg [3:0] expected = 4'd0;

    counter uut (.clk(clk), .rst(rst), .q(q));

    always #5 clk = ~clk;

    // Reference model: predicts what q should be after each rising edge
    always @(posedge clk) begin
        cycle    <= cycle + 1;
        expected <= rst ? 4'd0 : expected + 4'd1;
    end

    // Checker: compare DUT against model on the falling edge (stable point)
    always @(negedge clk) begin
        if (q !== expected) begin
            errors = errors + 1;
            $display("FAIL t=%0t cycle=%0d: q=%0d expected=%0d",
                     $time, cycle, q, expected);
        end
    end

    initial begin
        $dumpfile("build/tb_counter.vcd");
        $dumpvars(0, tb_counter);

        // Initial reset
        repeat (2) @(negedge clk);
        rst = 0;

        // Run past the 15 -> 0 wraparound
        repeat (20) @(negedge clk);

        // Mid-run reset
        rst = 1;
        @(negedge clk);
        rst = 0;

        repeat (10) @(negedge clk);

        if (errors == 0)
            $display("PASS: %0d cycles checked, no mismatches", cycle);
        else
            $display("FAIL: %0d mismatches", errors);

        $finish;
    end
endmodule
