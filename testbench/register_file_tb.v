
`timescale 1ns/1ps

module register_file_tb;

    reg clk;
    reg reset;
    reg RegWrite;

    reg [2:0] ReadReg1;
    reg [2:0] ReadReg2;
    reg [2:0] WriteReg;

    reg [7:0] WriteData;

    wire [7:0] ReadData1;
    wire [7:0] ReadData2;

    register_file uut (
        .clk(clk),
        .reset(reset),
        .RegWrite(RegWrite),
        .ReadReg1(ReadReg1),
        .ReadReg2(ReadReg2),
        .WriteReg(WriteReg),
        .WriteData(WriteData),
        .ReadData1(ReadData1),
        .ReadData2(ReadData2)
    );

    // Clock generation: 10 ns period
    always #5 clk = ~clk;

    initial begin

        clk = 0;
        reset = 1;
        RegWrite = 0;

        ReadReg1 = 0;
        ReadReg2 = 0;
        WriteReg = 0;
        WriteData = 0;

        // Reset register file
        #10;
        reset = 0;

        // Write 25 into R1
        WriteReg = 1;
        WriteData = 25;
        RegWrite = 1;
        #10;

        // Write 50 into R2
        WriteReg = 2;
        WriteData = 50;
        #10;

        RegWrite = 0;

        // Read R1 and R2 simultaneously
        ReadReg1 = 1;
        ReadReg2 = 2;
        #1;

        $display("R1 = %d", ReadData1);
        $display("R2 = %d", ReadData2);

        // Attempt to write 99 into R0
        WriteReg = 0;
        WriteData = 99;
        RegWrite = 1;
        #10;

        RegWrite = 0;
        ReadReg1 = 0;
        #1;

        $display("R0 = %d (must remain 0)", ReadData1);

        $finish;

    end

endmodule
