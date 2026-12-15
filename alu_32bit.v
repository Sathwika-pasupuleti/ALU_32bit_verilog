module alu_32bit(
    input [31:0] A,
    input [31:0] B,
    input [3:0] opcode,
    output reg [31:0] result,
    output zero
);

always @(*)
begin
    case(opcode)

        4'b0000: result = A + B;       // Addition

        4'b0001: result = A - B;       // Subtraction

        4'b0010: result = A * B;       // Multiplication

        4'b0011: result = A & B;       // AND

        4'b0100: result = A | B;       // OR

        4'b0101: result = A ^ B;       // XOR

        4'b0110: result = ~A;          // NOT

        4'b0111: result = A << 1;      // Left shift

        4'b1000: result = A >> 1;      // Right shift

        4'b1001: result = (A > B) ? 32'd1 : 32'd0; // Greater

        4'b1010: result = (A < B) ? 32'd1 : 32'd0; // Less

        4'b1011: result = (A == B) ? 32'd1 : 32'd0; // Equal

        default: result = 32'b0;

    endcase
end

assign zero = (result == 0);

endmodule