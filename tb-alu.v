`timescale 1ns/1ps
module tb_alu;
    reg  [7:0] a, b;
    reg  [2:0] op;
    wire [7:0] y;
    wire       zero, carry;

    alu uut (
        .a(a), .b(b), .op(op),
        .y(y), .zero(zero), .carry(carry)
    );

    initial begin
        $dumpfile("alu.vcd");
        $dumpvars(0, tb_alu);

        a = 8'd10; b = 8'd5; op = 3'b000; #10; // ADD: 10+5=15
        a = 8'd10; b = 8'd5; op = 3'b001; #10; // SUB: 10-5=5
        a = 8'b10101010; b = 8'b00001111; op = 3'b010; #10; // AND
        a = 8'b10101010; b = 8'b00001111; op = 3'b011; #10; // OR
        a = 8'b10101010; b = 8'b00001111; op = 3'b100; #10; // XOR
        $finish;
    end
endmodule
