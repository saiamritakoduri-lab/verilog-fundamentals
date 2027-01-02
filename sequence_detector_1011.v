module sequence_detector_1011 (
    input clk,
    input reset,
    input din,
    output reg dout
);

parameter S0 = 3'b000; // Nothing
parameter S1 = 3'b001; // Got 1
parameter S2 = 3'b010; // Got 10
parameter S3 = 3'b011; // Got 101
parameter S4 = 3'b100; // Got 1011

reg [2:0] state, next_state;

always @(posedge clk or posedge reset) begin
    if (reset)
        state <= S0;
    else
        state <= next_state;
end

always @(*) begin
    case (state)
        S0: next_state = din ? S1 : S0;
        S1: next_state = din ? S1 : S2;
        S2: next_state = din ? S3 : S0;
        S3: next_state = din ? S4 : S2;
        S4: next_state = din ? S1 : S2;
        default: next_state = S0;
    endcase
end

always @(*) begin
    dout = (state == S4);
end

endmodule