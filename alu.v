module alu(
    input  [7:0] a,
    input  [7:0] b,
    input  [2:0] op,
    output reg [7:0] y,
    output reg       zero,
    output reg       carry
);
    always @(*) begin
        y = 8'd0;
        carry = 1'b0;
        case (op)
            3'b000: {carry, y} = a + b; // ADD
            3'b001: {carry, y} = a - b; // SUB
            3'b010: y = a & b;          // AND
            3'b011: y = a | b;          // OR
            3'b100: y = a ^ b;          // XOR
            default: y = 8'd0;
        endcase
        zero = (y == 8'd0);
    end
endmodule
