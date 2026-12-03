
`timescale 1ns/1ps

module half_adder_tb;

reg A, B;
wire Sum, Carry;

half_adder uut (
    .A(A),
    .B(B),
    .Sum(Sum),
    .Carry(Carry)
);

integer i;

initial begin

    $dumpfile("half_adder.vcd");
    $dumpvars(0, half_adder_tb);

    $display("A B | Sum Carry");

    for (i = 0; i < 4; i = i + 1) begin
        {A,B} = i;
        #10;
        $display("%b %b |  %b    %b",
        A, B, Sum, Carry);
    end

    $finish;

end

endmodule
