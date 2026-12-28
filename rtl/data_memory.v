module data_memory (
    input clk,
    input MemRead,
    input MemWrite,

    input [7:0] address,
    input [7:0] write_data,

    output [7:0] read_data
);

    reg [7:0] memory [0:255];

    integer i;


    initial begin
        for (i = 0; i < 256; i = i + 1) begin
            memory[i] = 8'b00000000;
        end
    end

    always @(posedge clk) begin
        if (MemWrite) begin
            memory[address] <= write_data;
        end
    end

    assign read_data = MemRead ? memory[address] : 8'b00000000;

endmodule