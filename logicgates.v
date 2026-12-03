
module logic_gates (
    input A, B,
    output Y_AND,
    output Y_OR,
    output Y_NOT,
    output Y_NAND,
    output Y_NOR,
    output Y_XOR
);

assign Y_AND  = A & B;
assign Y_OR   = A | B;
assign Y_NOT  = ~A;
assign Y_NAND = ~(A & B);
assign Y_NOR  = ~(A | B);
assign Y_XOR  = A ^ B;

endmodule
