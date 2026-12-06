`timescale 1ns/1ps

module mux_4to1_tb;

reg [3:0] I;
reg [1:0] S;
wire Y;

integer d, s;

mux_4to1 uut (
    .I0(I[0]),
    .I1(I[1]),
    .I2(I[2]),
    .I3(I[3]),
    .S(S),
    .Y(Y)
);

initial begin
    $display("I3 I2 I1 I0 | S | Y | Status");

    for (d = 0; d < 16; d = d + 1) begin
        I = d;

        for (s = 0; s < 4; s = s + 1) begin
            S = s;
            #10;

            if (Y === I[S])
                $display("%b | %b | %b | PASS",
                         I, S, Y);
            else
                $display("%b | %b | %b | FAIL",
                         I, S, Y);
        end
    end

    $finish;
end

endmodule
