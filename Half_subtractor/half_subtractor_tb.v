
`timescale 1ns/1ps

module half_subtractor_tb;

reg A, B;
wire D, Bout;

integer i;

half_subtractor uut (
    .A(A),
    .B(B),
    .D(D),
    .Bout(Bout)
);

initial begin
    $display("A B | D Bout | Status");

    for (i = 0; i < 4; i = i + 1) begin
        {A, B} = i;
        #10;

        if ((D === (A ^ B)) && (Bout === (~A & B)))
            $display("%b %b | %b   %b   | PASS",
                     A, B, D, Bout);
        else
            $display("%b %b | %b   %b   | FAIL",
                     A, B, D, Bout);
    end

    $finish;
end

endmodule
