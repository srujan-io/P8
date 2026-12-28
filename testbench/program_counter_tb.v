
`timescale 1ns/1ps

module program_counter_tb;

    reg clk;
    reg reset;
    reg PCWrite;

    reg BranchTaken;
    reg Jump;

    reg [5:0] branch_offset;
    reg [7:0] jump_target;

    wire [7:0] PC;

    program_counter uut (
        .clk(clk),
        .reset(reset),
        .PCWrite(PCWrite),
        .BranchTaken(BranchTaken),
        .Jump(Jump),
        .branch_offset(branch_offset),
        .jump_target(jump_target),
        .PC(PC)
    );

    always #5 clk = ~clk;

    task check;
        input [7:0] expected;
        input [127:0] test_name;

        begin
            @(posedge clk);
            #1;

            if (PC === expected)
                $display("PASS: %s | PC = %d", test_name, PC);
            else
                $display("FAIL: %s | Expected = %d, Got = %d",
                         test_name, expected, PC);
        end
    endtask

    initial begin

        clk = 0;
        reset = 1;
        PCWrite = 1;

        BranchTaken = 0;
        Jump = 0;

        branch_offset = 0;
        jump_target = 0;


        check(8'd0, "RESET");
        reset = 0;

    
        check(8'd1, "INCREMENT 1");
        check(8'd2, "INCREMENT 2");


        BranchTaken = 1;
        branch_offset = 6'd3;
        check(8'd6, "POSITIVE BRANCH");

        branch_offset = -6'sd2;
        check(8'd5, "NEGATIVE BRANCH");

        
        BranchTaken = 0;
        Jump = 1;
        jump_target = 8'd100;
        check(8'd100, "JUMP");

        
        Jump = 0;
        PCWrite = 0;
        check(8'd100, "PC HOLD");

        
        PCWrite = 1;
        check(8'd101, "RESUME");

        
        reset = 1;
        check(8'd0, "RESET AGAIN");

        $display("\nPC TESTING COMPLETE");
        $finish;

    end

endmodule
