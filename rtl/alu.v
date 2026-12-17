
module alu (
    input  [7:0] A,
    input  [7:0] B,
    input  [3:0] alu_control,

    output reg [7:0] result,
    output zero,
    output negative,
    output reg carry
);

    always @(*) begin

        // Default values
        result = 8'b00000000;
        carry  = 1'b0;

        case (alu_control)

            // ADD
            4'b0000: begin
                {carry, result} = {1'b0, A} + {1'b0, B};
            end

            // SUB
            4'b0001: begin
                result = A - B;
                carry  = (A >= B); // 1 = no borrow
            end

            // AND
            4'b0010: begin
                result = A & B;
            end

            // OR
            4'b0011: begin
                result = A | B;
            end

            // XOR
            4'b0100: begin
                result = A ^ B;
            end

            // NOT
            4'b0101: begin
                result = ~A;
            end

            // SHIFT LEFT
            4'b0110: begin
                result = A << B[2:0];
            end

            // SHIFT RIGHT (logical)
            4'b0111: begin
                result = A >> B[2:0];
            end

            // Reserved operation
            default: begin
                result = 8'b00000000;
                carry  = 1'b0;
            end

        endcase
    end

    assign zero     = (result == 8'b00000000);
    assign negative = result[7];

endmodule