`timescale 1ns/1ps

module counter_tb;
    reg clk, rst, en;
    wire [3:0] count;

    counter dut (.clk(clk), .rst(rst), .en(en), .count(count));

    // Clock: 10ns period
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("counter.vcd");
        $dumpvars(0, counter_tb);

        rst = 1; en = 0;
        #20;                 // 2 cycle reset
        rst = 0; en = 1;     // counting shuru
        #100;                // 10 count
        en = 0;              // pause karke dekho
        #30;
        en = 1;              // phir shuru, 15 ke baad 0 par wrap hoga
        #100;
        $finish;
    end

    initial
        $monitor("Time=%0t rst=%b en=%b count=%d", $time, rst, en, count);
endmodule