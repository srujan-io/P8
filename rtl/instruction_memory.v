
module instruction_memory (

    input [7:0] address,

    output [15:0] instruction

);


    reg [15:0] memory [0:255];

    integer i;


    initial begin

        for (i = 0; i < 256; i = i + 1)
            memory[i] = 16'h0000;

        $readmemh("programs/program.hex", memory);

    end

    assign instruction = memory[address];

endmodule
