
`timescale 1ns/1ps

module p8_top_tb;

    reg clk;
    reg reset;

    wire [7:0] debug_PC;
    wire [15:0] debug_instruction;
    wire halted;

    integer cycles;

    p8_top uut (
        .clk(clk),
        .reset(reset),
        .debug_PC(debug_PC),
        .debug_instruction(debug_instruction),
        .halted(halted)
    );

    always #5 clk = ~clk;

    initial begin

        clk = 0;
        reset = 1;
        cycles = 0;

        $display("\n========== P8 CPU SIMULATION ==========\n");

        repeat (2) @(posedge clk);

        @(negedge clk);
        reset = 0;

        while (!halted && cycles < 20) begin

            @(posedge clk);
            #1;

            $display(
                "Cycle=%0d | PC=%0d | Instruction=%h | Halt=%b",
                cycles,
                debug_PC,
                debug_instruction,
                halted
            );

            cycles = cycles + 1;

        end

        #1;
        $display("R1 = %0d", uut.RF.registers[1]);
        $display("R2 = %0d", uut.RF.registers[2]);

        if (
            uut.RF.registers[1] == 5 &&
            uut.RF.registers[2] == 5 &&
            halted == 1
        )
            $display("LOOP TEST PASSED!");
        else
            $display("LOOP TEST FAILED!");
                $finish;

            end

endmodule
