`timescale 1ns/1ps

module full_sub_tb;

reg A, B, Bin;
wire D, Bout;

integer i;

full_subtractor uut (
    .A(A),
    .B(B),
    .Bin(Bin),
    .D(D),
    .Bout(Bout)
);

initial begin

    $display("A B Bin | D Bout");

    for(i = 0; i < 8; i = i + 1)
    begin
        {A, B, Bin} = i;
        #10;

        $display("%b %b %b | %b %b",
                  A, B, Bin, D, Bout);
    end

    $finish;

end

endmodule
