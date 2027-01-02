`timescale 1ns/1ps
module TLC_tb;
    reg clk, rst;
    wire [2:0] highway, side;

    TLC dut (.clk(clk), .rst(rst), .highway(highway), .side(side));

    always #5 clk = ~clk;

    initial begin
        clk = 0; rst = 1;
        #20 rst = 0;
        #500 $finish;
    end

    initial $monitor("Time=%0t Highway=%b Side=%b", $time, highway, side);
endmodule