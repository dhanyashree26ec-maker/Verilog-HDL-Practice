`timescale 1ns/1ps

module mux_2to1_tb;

reg A, B, S;
wire Y;

integer i;

mux_2to1 uut (
    .A(A),
    .B(B),
    .S(S),
    .Y(Y)
);

initial begin
    $display("A B S | Y | Status");

    for (i = 0; i < 8; i = i + 1) begin
        {A, B, S} = i;
        #10;

        if (Y === (S ? B : A))
            $display("%b %b %b | %b | PASS",
                     A, B, S, Y);
        else
            $display("%b %b %b | %b | FAIL",
                     A, B, S, Y);
    end

    $finish;
end

endmodule
