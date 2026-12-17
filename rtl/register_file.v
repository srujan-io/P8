
module register_file (
    input clk,
    input reset,
    input RegWrite,

    input [2:0] ReadReg1,
    input [2:0] ReadReg2,
    input [2:0] WriteReg,

    input [7:0] WriteData,

    output [7:0] ReadData1,
    output [7:0] ReadData2
);

    // Eight 8-bit registers
    reg [7:0] registers [0:7];

    integer i;

    // Synchronous reset and write
    always @(posedge clk) begin

        if (reset) begin
            for (i = 0; i < 8; i = i + 1)
                registers[i] <= 8'b00000000;
        end

        else if (RegWrite && WriteReg != 3'b000) begin
            registers[WriteReg] <= WriteData;
        end

    end

    // Asynchronous read ports
    assign ReadData1 =
        (ReadReg1 == 3'b000) ? 8'b00000000 : registers[ReadReg1];

    assign ReadData2 =
        (ReadReg2 == 3'b000) ? 8'b00000000 : registers[ReadReg2];

endmodule
