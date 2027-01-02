`timescale 1ns/1ps

module sequence_detector_1011_tb;

reg clk;
reg reset;
reg din;
wire dout;

sequence_detector_1011 dut (
    .clk(clk),
    .reset(reset),
    .din(din),
    .dout(dout)
);

always #5 clk = ~clk;

task send_bit(input b);
begin
    din = b;
    #10;
end
endtask

initial begin
    clk = 0;
    reset = 1;
    din = 0;
    #10 reset = 0;

    // Sequence: 1 0 1 1 0 1 0 1 1
    send_bit(1);
    send_bit(0);
    send_bit(1);
    send_bit(1); // dout = 1 yahan
    send_bit(0);
    send_bit(1);
    send_bit(0);
    send_bit(1);
    send_bit(1); // dout = 1 dobara
    send_bit(0);

    #20 $finish;
end

initial begin
    $monitor("Time=%0t din=%b dout=%b state=%b", $time, din, dout, dut.state);
end

endmodule