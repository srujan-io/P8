
`timescale 1ns/1ps

module alu_tb;

    reg [7:0] A, B;
    reg [3:0] alu_control;

    wire [7:0] result;
    wire zero, negative, carry;

    integer passed;
    integer failed;

    alu uut (
        .A(A),
        .B(B),
        .alu_control(alu_control),
        .result(result),
        .zero(zero),
        .negative(negative),
        .carry(carry)
    );

    task check;
        input [7:0] expected;
        input [127:0] test_name;
        begin
            #10;
            if (result === expected) begin
                $display("PASS: %s | Result = %d",
                         test_name, result);
                passed = passed + 1;
            end
            else begin
                $display("FAIL: %s | Expected = %d, Got = %d",
                         test_name, expected, result);
                failed = failed + 1;
            end
        end
    endtask

    initial begin

        passed = 0;
        failed = 0;

        A = 8'd15;
        B = 8'd3;

        alu_control = 4'b0000;
        check(8'd18, "ADD");

        alu_control = 4'b0001;
        check(8'd12, "SUB");

        alu_control = 4'b0010;
        check(8'd3, "AND");

        alu_control = 4'b0011;
        check(8'd15, "OR");

        alu_control = 4'b0100;
        check(8'd12, "XOR");

        alu_control = 4'b0101;
        check(8'd240, "NOT");

        alu_control = 4'b0110;
        check(8'd120, "SHL");

        alu_control = 4'b0111;
        check(8'd1, "SHR");

        // Overflow test: 250 + 10 = 4 (8-bit wraparound)
        A = 8'd250;
        B = 8'd10;
        alu_control = 4'b0000;
        check(8'd4, "ADD OVERFLOW");

        // Underflow test: 3 - 5 = 254
        A = 8'd3;
        B = 8'd5;
        alu_control = 4'b0001;
        check(8'd254, "SUB UNDERFLOW");

        // Zero flag test
        A = 8'd10;
        B = 8'd10;
        alu_control = 4'b0001;
        #10;
        if (zero) begin
            $display("PASS: ZERO FLAG");
            passed = passed + 1;
        end
        else begin
            $display("FAIL: ZERO FLAG");
            failed = failed + 1;
        end

        // Negative flag test
        A = 8'd0;
        B = 8'd1;
        alu_control = 4'b0001;
        #10;
        if (negative) begin
            $display("PASS: NEGATIVE FLAG");
            passed = passed + 1;
        end
        else begin
            $display("FAIL: NEGATIVE FLAG");
            failed = failed + 1;
        end

        $display("\n---------------------------");
        $display("PASSED: %0d", passed);
        $display("FAILED: %0d", failed);
        $display("---------------------------");

        $finish;
    end

endmodule
