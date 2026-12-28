module p8_top (
    input clk,
    input reset,

    output [7:0] debug_PC,
    output [15:0] debug_instruction,
    output halted
);



    wire [7:0] PC;
    wire [15:0] instruction;

    wire [3:0] opcode;

    wire RegWrite;
    wire ALUSrc;
    wire MemRead;
    wire MemWrite;
    wire MemToReg;
    wire Branch;
    wire BranchNE;
    wire Jump;
    wire [3:0] ALUControl;
    wire Halt;
    wire PCWrite;

    wire [2:0] ReadReg1;
    wire [2:0] ReadReg2;

    wire [7:0] ReadData1;
    wire [7:0] ReadData2;

    wire [7:0] immediate;
    wire [7:0] ALU_B;
    wire [7:0] ALU_result;

    wire ALU_zero;
    wire ALU_negative;
    wire ALU_carry;

    wire [7:0] memory_data;
    wire [7:0] writeback_data;

    wire registers_equal;
    wire BranchTaken;



    assign opcode = instruction[15:12];



    control_unit CU (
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



    assign ReadReg1 =
        (opcode == 4'hC || opcode == 4'hD)
        ? instruction[11:9]
        : (opcode == 4'h9)
        ? 3'b000
        : instruction[8:6];

    assign ReadReg2 =
        (opcode == 4'hB)
        ? instruction[11:9]
        : (opcode == 4'hC || opcode == 4'hD)
        ? instruction[8:6]
        : instruction[5:3];



    register_file RF (
        .clk(clk),
        .reset(reset),

        .RegWrite(RegWrite),

        .ReadReg1(ReadReg1),
        .ReadReg2(ReadReg2),

        .WriteReg(instruction[11:9]),
        .WriteData(writeback_data),

        .ReadData1(ReadData1),
        .ReadData2(ReadData2)
    );



    assign immediate =
        (opcode == 4'h9)
        ? instruction[8:1]
        : {{2{instruction[5]}}, instruction[5:0]};



    assign ALU_B =
        ALUSrc ? immediate : ReadData2;



    alu ALU (
        .A(ReadData1),
        .B(ALU_B),

        .alu_control(ALUControl),

        .result(ALU_result),

        .zero(ALU_zero),
        .negative(ALU_negative),
        .carry(ALU_carry)
    );



    data_memory DM (
        .clk(clk),

        .MemRead(MemRead),
        .MemWrite(MemWrite),

        .address(ALU_result),
        .write_data(ReadData2),

        .read_data(memory_data)
    );



    assign writeback_data =
        MemToReg ? memory_data : ALU_result;



    assign registers_equal =
        (ReadData1 == ReadData2);

    assign BranchTaken =
        Branch & (BranchNE ? !registers_equal : registers_equal);


    program_counter PC_UNIT (
        .clk(clk),
        .reset(reset),

        .PCWrite(PCWrite),

        .BranchTaken(BranchTaken),
        .Jump(Jump),

        .branch_offset(instruction[5:0]),
        .jump_target(instruction[11:4]),

        .PC(PC)
    );


    instruction_memory IM (
        .address(PC),
        .instruction(instruction)
    );



    assign debug_PC = PC;
    assign debug_instruction = instruction;
    assign halted = Halt;

endmodule