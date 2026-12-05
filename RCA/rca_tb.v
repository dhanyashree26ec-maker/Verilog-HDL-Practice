
module ripple_carry_adder_tb;

reg [3:0] A, B;
reg Cin;

wire [3:0] Sum;
wire Cout;

integer i, j, k;
integer test_count;

reg [4:0] expected;

// Instantiate RCA
ripple_carry_adder uut (
    .A(A),
    .B(B),
    .Cin(Cin),
    .Sum(Sum),
    .Cout(Cout)
);

initial begin

    test_count = 0;

    for (i = 0; i < 16; i = i + 1) begin
        for (j = 0; j < 16; j = j + 1) begin
            for (k = 0; k < 2; k = k + 1) begin

                A = i;
                B = j;
                Cin = k;

                expected = A + B + Cin;

                #10;

                test_count = test_count + 1;

                if ({Cout, Sum} === expected) begin
                    $display("PASS: A=%b B=%b Cin=%b Sum=%b Cout=%b",
                              A, B, Cin, Sum, Cout);
                end
                else begin
                    $display("FAIL: A=%b B=%b Cin=%b Expected=%b Actual=%b",
                              A, B, Cin, expected, {Cout, Sum});
                end

            end
        end
    end

    $display("--------------------------------");
    $display("Total test cases = %d", test_count);
    $display("Verification completed");
    $display("--------------------------------");

    $finish;

end

endmodule
