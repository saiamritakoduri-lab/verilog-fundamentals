`timescale 1ns/1ps

module mux4x1_tb;

reg  [7:0] a, b, c, d;
reg  [1:0] sel;
wire [7:0] y;

mux4x1 #(.WIDTH(8)) dut (
    .a(a),
    .b(b),
    .c(c),
    .d(d),
    .sel(sel),
    .y(y)
);

initial begin
    a = 8'd10;
    b = 8'd20;
    c = 8'd25;
    d = 8'd40;

    sel = 2'b00; #10;
    sel = 2'b01; #10;
    sel = 2'b10; #10;
    sel = 2'b11; #10;

    $finish;
end

initial begin
    $monitor("Time=%0t sel=%b y=%d", $time, sel, y);
end

endmodule