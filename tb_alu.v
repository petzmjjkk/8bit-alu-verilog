`timescale 1ns/1ps
module tb_alu;
    reg  [7:0] a, b;
    reg  [2:0] op;
    wire [7:0] y;
    wire       zero, carry;
    integer    err = 0;

    alu uut (
        .a(a), .b(b), .op(op),
        .y(y), .zero(zero), .carry(carry)
    );

    task check;
        input [7:0] exp_y;
        input       exp_zero;
        begin
            #10;
            if (y !== exp_y || zero !== exp_zero) begin
                $display("[FAIL] op=%b a=%d b=%d -> y=%d zero=%b (exp y=%d zero=%b)",
                         op, a, b, y, zero, exp_y, exp_zero);
                err = err + 1;
            end else begin
                $display("[PASS] op=%b a=%d b=%d -> y=%d zero=%b", op, a, b, y, zero);
            end
        end
    endtask

    initial begin
        $dumpfile("alu.vcd");
        $dumpvars(0, tb_alu);

        a = 8'd10; b = 8'd5; op = 3'b000; check(8'd15, 1'b0); // ADD
        a = 8'd5;  b = 8'd5; op = 3'b001; check(8'd0,  1'b1); // SUB, zero=1
        a = 8'b10101010; b = 8'b00001111; op = 3'b010; check(8'b00001010, 1'b0); // AND
        a = 8'b10101010; b = 8'b00001111; op = 3'b011; check(8'b10101111, 1'b0); // OR
        a = 8'b10101010; b = 8'b00001111; op = 3'b100; check(8'b10100101, 1'b0); // XOR

        if (err == 0)
            $display("=== ALL TESTS PASSED ===");
        else
            $display("=== %0d TESTS FAILED ===", err);
        $finish;
    end
endmodule
