
`timescale 1ns/1ps

module logic_gates_tb;

reg A, B;

wire Y_AND;
wire Y_OR;
wire Y_NOT;
wire Y_NAND;
wire Y_NOR;
wire Y_XOR;

logic_gates uut (
    .A(A),
    .B(B),
    .Y_AND(Y_AND),
    .Y_OR(Y_OR),
    .Y_NOT(Y_NOT),
    .Y_NAND(Y_NAND),
    .Y_NOR(Y_NOR),
    .Y_XOR(Y_XOR)
);

integer i;

initial begin

    $dumpfile("logic_gates.vcd");
    $dumpvars(0, logic_gates_tb);

    $display("A B | AND OR NOT NAND NOR XOR");
    $display("--------------------------------");

    for (i = 0; i < 4; i = i + 1) begin
        {A, B} = i;
        #10;

        $display("%b %b |  %b   %b   %b    %b    %b   %b",
        A, B, Y_AND, Y_OR, Y_NOT,
        Y_NAND, Y_NOR, Y_XOR);
    end

    $finish;

end

endmodule
