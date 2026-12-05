`timescale 1ns/1ps

module full_adder_tb;

reg A, B, Cin;
wire Sum, Cout;

reg [1:0] expected;
integer i;

full_adder uut (
    .A(A),
    .B(B),
    .Cin(Cin),
    .Sum(Sum),
    .Cout(Cout)
);

initial begin
    $display("A B Cin | Sum Cout | Status");

    for (i = 0; i < 8; i = i + 1) begin
        {A, B, Cin} = i;
        #10;

        expected = A + B + Cin;

        if ({Cout, Sum} === expected)
            $display("%b %b %b | %b %b | PASS",
                     A, B, Cin, Sum, Cout);
        else
            $display("%b %b %b | %b %b | FAIL",
                     A, B, Cin, Sum, Cout);
    end

    $finish;
end

endmodule
