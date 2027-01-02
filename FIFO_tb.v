`timescale 1ns/1ps
module FIFO_tb;
    reg clk, rst, wr_en, rd_en;
    reg [7:0] din;
    wire [7:0] dout;
    wire full, empty;
    integer i;

    FIFO dut (.clk(clk), .rst(rst), .wr_en(wr_en), .rd_en(rd_en),
              .din(din), .dout(dout), .full(full), .empty(empty));

    always #5 clk = ~clk;

    initial begin
        clk = 0; rst = 1; wr_en = 0; rd_en = 0; din = 0;
        #20 rst = 0;

        for (i = 1; i <= 8; i = i + 1) begin
            @(posedge clk); wr_en = 1; din = i * 10;
        end
        @(posedge clk); wr_en = 0;
        $display("Full = %b", full);

        for (i = 1; i <= 8; i = i + 1) begin
            @(posedge clk); rd_en = 1;
            #1 $display("Read = %0d", dout);
        end
        @(posedge clk); rd_en = 0;
        $display("Empty = %b", empty);
        #20 $finish;
    end
endmodule