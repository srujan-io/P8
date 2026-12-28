`timescale 1ns/1ps

module data_memory_tb;

    reg clk;
    reg MemRead;
    reg MemWrite;

    reg [7:0] address;
    reg [7:0] write_data;

    wire [7:0] read_data;

    data_memory uut (
        .clk(clk),
        .MemRead(MemRead),
        .MemWrite(MemWrite),
        .address(address),
        .write_data(write_data),
        .read_data(read_data)
    );

    // Clock: 10 ns period
    always #5 clk = ~clk;

    initial begin

        clk = 0;
        MemRead = 0;
        MemWrite = 0;
        address = 0;
        write_data = 0;

        $display("P8 DATA MEMORY TEST");
        $display("-------------------");

        // Write 42 to address 5
        @(negedge clk);
        address = 8'd5;
        write_data = 8'd42;
        MemWrite = 1;

        @(negedge clk);
        MemWrite = 0;

        // Read address 5
        MemRead = 1;
        #1;
        $display("Address 5: Expected 42, Got %d", read_data);

        // Write 99 to address 10
        @(negedge clk);
        MemRead = 0;
        address = 8'd10;
        write_data = 8'd99;
        MemWrite = 1;

        @(negedge clk);
        MemWrite = 0;

        // Read address 10
        MemRead = 1;
        #1;
        $display("Address 10: Expected 99, Got %d", read_data);

        // Read address 5 again
        address = 8'd5;
        #1;
        $display("Address 5: Expected 42, Got %d", read_data);

        // Disable reading
        MemRead = 0;
        #1;
        $display("Read disabled: Expected 0, Got %d", read_data);

        $display("-------------------");
        $display("TEST COMPLETE");

        $finish;

    end

endmodule