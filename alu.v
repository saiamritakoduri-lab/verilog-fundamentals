module alu (
    input  [3:0] a,
    input  [3:0] b,
    input  [2:0] sel,
    output reg [3:0] result,
    output reg carry,
    output zero
);

always @(*) begin
    carry = 0;
    case (sel)
        3'b000: {carry, result} = a + b;  // Add
        3'b001: {carry, result} = a - b;  // Sub
        3'b010: result = a & b;           // AND
        3'b011: result = a | b;           // OR
        3'b100: result = a ^ b;           // XOR
        3'b101: result = ~a;              // NOT
        3'b110: result = (a > b) ? 4'd1 : 4'd0; // Compare
        3'b111: result = (a == b) ? 4'd1 : 4'd0;
        default: result = 4'd0;
    endcase
end

assign zero = (result == 4'd0);

endmodule