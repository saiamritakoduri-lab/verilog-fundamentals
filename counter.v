module counter (
    input clk,
    input rst,        // synchronous reset, active high
    input en,         // enable
    output reg [3:0] count
);

always @(posedge clk) begin
    if (rst)
        count <= 4'b0000;
    else if (en)
        count <= count + 1;
    // en = 0 hai to count wahi rukega
end

endmodule