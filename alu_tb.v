`timescale 1ns/1ps

module alu_tb;

reg  [3:0] a, b;
reg  [2:0] sel;
wire [3:0] result;
wire carry, zero;

alu dut (
    .a(a),
    .b(b),
    .sel(sel),
    .result(result),
    .carry(carry),
    .zero(zero)
);

initial begin
    $monitor("Time=%0t | a=%d b=%d sel=%b | result=%d carry=%b zero=%b",
              $time, a, b, sel, result, carry, zero);

    a = 4'd10; b = 4'd5;

    sel = 3'b000; #10;  // Add: 15
    sel = 3'b001; #10;  // Sub: 5
    sel = 3'b010; #10;  // AND
    sel = 3'b011; #10;  // OR
    sel = 3'b100; #10;  // XOR
    sel = 3'b101; #10;  // NOT
    sel = 3'b110; #10;  // a > b : 1
    sel = 3'b111; #10;  // a == b : 0

    a = 4'd5; b = 4'd5;
    sel = 3'b001; #10;  // Sub: 0, zero = 1
    sel = 3'b111; #10;  // a == b : 1

    $finish;
end

endmodule