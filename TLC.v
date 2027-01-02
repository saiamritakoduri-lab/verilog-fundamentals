module TLC (
    input clk,
    input rst,
    output reg [2:0] highway,
    output reg [2:0] side
);
    parameter S0 = 2'b00, S1 = 2'b01, S2 = 2'b10, S3 = 2'b11;
    parameter RED = 3'b100, YELLOW = 3'b010, GREEN = 3'b001;

    reg [1:0] state;
    reg [3:0] count;

    always @(posedge clk) begin
        if (rst) begin
            state <= S0;
            count <= 0;
        end else begin
            case (state)
                S0: if (count == 9) begin state <= S1; count <= 0; end
                    else count <= count + 1;
                S1: if (count == 2) begin state <= S2; count <= 0; end
                    else count <= count + 1;
                S2: if (count == 9) begin state <= S3; count <= 0; end
                    else count <= count + 1;
                S3: if (count == 2) begin state <= S0; count <= 0; end
                    else count <= count + 1;
            endcase
        end
    end

    always @(*) begin
        case (state)
            S0: begin highway = GREEN;  side = RED;    end
            S1: begin highway = YELLOW; side = RED;    end
            S2: begin highway = RED;    side = GREEN;  end
            S3: begin highway = RED;    side = YELLOW; end
        endcase
    end
endmodule