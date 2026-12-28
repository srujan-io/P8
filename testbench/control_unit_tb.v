
`timescale 1ns/1ps

module control_unit_tb;

    reg [3:0] opcode;

    wire RegWrite, ALUSrc;
    wire MemRead, MemWrite, MemToReg;
    wire Branch, BranchNE, Jump;
    wire [3:0] ALUControl;
    wire Halt, PCWrite;

    integer i;

    control_unit uut (
        .opcode(opcode),
        .RegWrite(RegWrite),
        .ALUSrc(ALUSrc),
        .MemRead(MemRead),
        .MemWrite(MemWrite),
        .MemToReg(MemToReg),
        .Branch(Branch),
        .BranchNE(BranchNE),
        .Jump(Jump),
        .ALUControl(ALUControl),
        .Halt(Halt),
        .PCWrite(PCWrite)
    );

    initial begin

        $display("P8 CONTROL UNIT TEST");
        $display("--------------------");

        for (i = 0; i < 16; i = i + 1) begin

            opcode = i;
            #10;

            $display(
                "Opcode=%h | RegWrite=%b | ALUSrc=%b | MemRead=%b | MemWrite=%b | Branch=%b | BranchNE=%b | Jump=%b | Halt=%b | PCWrite=%b | ALU=%b",
                opcode,
                RegWrite,
                ALUSrc,
                MemRead,
                MemWrite,
                Branch,
                BranchNE,
                Jump,
                Halt,
                PCWrite,
                ALUControl
            );

        end

        $finish;

    end

endmodule
