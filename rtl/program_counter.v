module program_counter (
    input clk,
    input reset,
    input PCWrite,

    input BranchTaken,
    input Jump,

    input [5:0] branch_offset,
    input [7:0] jump_target,

    output reg [7:0] PC
);

    wire [7:0] signed_offset;

    assign signed_offset = {
        {2{branch_offset[5]}},
        branch_offset
    };

    always @(posedge clk) begin

        if (reset) begin
            PC <= 8'b00000000;
        end

        else if (PCWrite) begin

            if (Jump) begin
                PC <= jump_target;
            end

            else if (BranchTaken) begin
                PC <= PC + 8'd1 + signed_offset;
            end

            else begin
                PC <= PC + 8'd1;
            end

        end

    end

endmodule
