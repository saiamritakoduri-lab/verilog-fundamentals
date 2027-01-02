`timescale 1ns/1ps

module universalshiftregister_tb;

reg clk;
reg reset;
reg [1:0] mode;
reg [3:0] parallel_in;
reg serial_in_right;
reg serial_in_left;
wire [3:0] q;

universalshiftregister dut (
    .clk(clk),
    .reset(reset),
    .mode(mode),
    .parallel_in(parallel_in),
    .serial_in_right(serial_in_right),
    .serial_in_left(serial_in_left),
    .q(q)
);

always #5 clk = ~clk;

initial begin
    clk = 0;
    reset = 1;
    mode = 2'b00;
    parallel_in = 4'b1010;
    serial_in_right = 1;
    serial_in_left = 0;

    #10 reset = 0;

    // Parallel Load: q = 1010
    mode = 2'b11;
    #10;

    // Hold: q = 1010
    mode = 2'b00;
    #10;

    // Shift Right: q = 1101
    mode = 2'b01;
    serial_in_right = 1;
    #10;

    // Shift Right again: q = 1110
    #10;

    // Shift Left: q = 1100
    mode = 2'b10;
    serial_in_left = 0;
    #10;

    // Shift Left again: q = 1000
    #10;

    $finish;
end

initial begin
    $monitor("Time=%0t mode=%b q=%b", $time, mode, q);
end

endmodule