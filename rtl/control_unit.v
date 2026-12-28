
module control_unit (

    input [3:0] opcode,

    output reg RegWrite,
    output reg ALUSrc,

    output reg MemRead,
    output reg MemWrite,
    output reg MemToReg,

    output reg Branch,
    output reg BranchNE,
    output reg Jump,

    output reg [3:0] ALUControl,

    output reg Halt,
    output reg PCWrite

);

    always @(*) begin

        // Safe default values
        RegWrite  = 0;
        ALUSrc    = 0;

        MemRead   = 0;
        MemWrite  = 0;
        MemToReg  = 0;

        Branch    = 0;
        BranchNE  = 0;
        Jump      = 0;

        ALUControl = 4'b0000;

        Halt      = 0;
        PCWrite   = 1;

        case (opcode)

            // ADD
            4'h0: begin
                RegWrite = 1;
                ALUControl = 4'b0000;
            end

            // SUB
            4'h1: begin
                RegWrite = 1;
                ALUControl = 4'b0001;
            end

            // ADDI
            4'h2: begin
                RegWrite = 1;
                ALUSrc = 1;
                ALUControl = 4'b0000;
            end

            // AND
            4'h3: begin
                RegWrite = 1;
                ALUControl = 4'b0010;
            end

            // OR
            4'h4: begin
                RegWrite = 1;
                ALUControl = 4'b0011;
            end

            // XOR
            4'h5: begin
                RegWrite = 1;
                ALUControl = 4'b0100;
            end

            // NOT
            4'h6: begin
                RegWrite = 1;
                ALUControl = 4'b0101;
            end

            // SHL
            4'h7: begin
                RegWrite = 1;
                ALUControl = 4'b0110;
            end

            // SHR
            4'h8: begin
                RegWrite = 1;
                ALUControl = 4'b0111;
            end

            // MOVI
            4'h9: begin
                RegWrite = 1;
                ALUSrc = 1;
                ALUControl = 4'b0000;
            end

            // LOAD
            4'hA: begin
                RegWrite = 1;
                ALUSrc = 1;
                MemRead = 1;
                MemToReg = 1;
                ALUControl = 4'b0000;
            end

            // STORE
            4'hB: begin
                ALUSrc = 1;
                MemWrite = 1;
                ALUControl = 4'b0000;
            end

            // BEQ
            4'hC: begin
                Branch = 1;
                BranchNE = 0;
            end

            // BNE
            4'hD: begin
                Branch = 1;
                BranchNE = 1;
            end

            // JMP
            4'hE: begin
                Jump = 1;
            end

            // HALT
            4'hF: begin
                Halt = 1;
                PCWrite = 0;
            end

            // Invalid opcode: safe control outputs
            default: begin
                RegWrite = 0;
                PCWrite = 0;
            end

        endcase

    end

endmodule
