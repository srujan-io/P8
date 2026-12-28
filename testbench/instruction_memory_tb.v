
`timescale 1ns/1ps

module instruction_memory_tb;

    reg [7:0] address;
    wire [15:0] instruction;

    instruction_memory uut (
        .address(address),
        .instruction(instruction)
    );

    initial begin

        address = 0;
        #10;
        $display("Address %d: %h", address, instruction);

        address = 1;
        #10;
        $display("Address %d: %h", address, instruction);

        address = 2;
        #10;
        $display("Address %d: %h", address, instruction);

        address = 3;
        #10;
        $display("Address %d: %h", address, instruction);

        $finish;

    end

endmodule
