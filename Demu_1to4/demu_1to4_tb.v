`timescale 1ns/1ps

module demux_1to4_tb;

reg D;
reg [1:0] S;
wire [3:0] Y;

reg [3:0] expected;
integer i;

demux_1to4 uut (
    .D(D),
    .S(S),
    .Y(Y)
);

initial begin
    $display("D S | Y | Status");

    for (i = 0; i < 8; i = i + 1) begin
        {D, S} = i;
        #10;

        expected = D ? (4'b0001 << S) : 4'b0000;

        if (Y === expected)
            $display("%b %b | %b | PASS", D, S, Y);
        else
            $display("%b %b | %b | FAIL", D, S, Y);
    end

    $finish;
end

endmodule
