module tb_alu_32bit;

reg [31:0] A, B;
reg [3:0] opcode;

wire [31:0] result;
wire zero;

alu uut(
    .A(A),
    .B(B),
    .opcode(opcode),
    .result(result),
    .zero(zero)
);

initial
begin

    // Test Addition
    A = 32'd20;
    B = 32'd10;
    opcode = 4'b0000;
    #10;

    // Test Subtraction
    opcode = 4'b0001;
    #10;

    // Test Multiplication
    opcode = 4'b0010;
    #10;

    // Test AND
    opcode = 4'b0011;
    #10;

    // Test OR
    opcode = 4'b0100;
    #10;

    // Test XOR
    opcode = 4'b0101;
    #10;

    // Test NOT
    opcode = 4'b0110;
    #10;

    // Test Left Shift
    opcode = 4'b0111;
    #10;

    // Test Right Shift
    opcode = 4'b1000;
    #10;

    // Test Greater
    opcode = 4'b1001;
    #10;

    // Test Less
    opcode = 4'b1010;
    #10;

    // Test Equal
    opcode = 4'b1011;
    #10;

    $finish;

end

initial
begin
    $monitor("A=%d B=%d opcode=%b result=%d zero=%b",
              A, B, opcode, result, zero);
end

endmodule