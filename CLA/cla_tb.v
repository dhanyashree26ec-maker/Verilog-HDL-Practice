
`timescale 1ns/1ps

module carry_lookahead_adder_tb;

reg [3:0] A, B;
reg Cin;

wire [3:0] Sum;
wire Cout;

integer i, j, k;
integer pass_count, fail_count;

reg [4:0] expected;

// Instantiate CLA
carry_lookahead_adder uut (
    .A(A),
    .B(B),
    .Cin(Cin),
    .Sum(Sum),
    .Cout(Cout)
);

initial begin

    pass_count = 0;
    fail_count = 0;

    // Test all possible input combinations
    for (i = 0; i < 16; i = i + 1) begin
        for (j = 0; j < 16; j = j + 1) begin
            for (k = 0; k < 2; k = k + 1) begin

                A = i;
                B = j;
                Cin = k;

                expected = {1'b0, A} + {1'b0, B} + Cin;

                #10;

                if ({Cout, Sum} === expected) begin
                    pass_count = pass_count + 1;
                end
                else begin
                    fail_count = fail_count + 1;

                    $display("FAIL: A=%b B=%b Cin=%b Expected=%b Actual=%b",
                             A, B, Cin, expected, {Cout, Sum});
                end

            end
        end
    end

    $display("--------------------------------");
    $display("Total test cases = %d", pass_count + fail_count);
    $display("Passed cases = %d", pass_count);
    $display("Failed cases = %d", fail_count);
    $display("--------------------------------");

    if (fail_count == 0)
        $display("ALL TEST CASES PASSED!");
    else
        $display("VERIFICATION FAILED!");

    $finish;

end

endmodule
