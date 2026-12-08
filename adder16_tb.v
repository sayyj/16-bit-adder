module adder16_tb;

// ---------- 1-bit full adder: all 8 rows ----------
reg  fa_a, fa_b, fa_cin;
wire fa_sum, fa_cout;

full_adder FA_DUT (.a(fa_a), .b(fa_b), .cin(fa_cin),
                   .sum(fa_sum), .cout(fa_cout));

// ---------- 16-bit adder ----------
reg  [15:0] a, b;
reg         cin;
wire [15:0] sum;
wire        cout;

adder16 DUT (.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));

integer passed, failed;
integer i;
reg [16:0] expected;    // 17 bits: 16 sum bits + carry-out
reg [1:0]  fa_expected; // {cout, sum}

// Check one 16-bit case against the + operator
task check16;
    input [15:0] ta, tb;
    input        tcin;
    begin
        a = ta; b = tb; cin = tcin;
        #1;
        expected = ta + tb + tcin;
        if ({cout, sum} === expected)
            passed = passed + 1;
        else begin
            failed = failed + 1;
            $display("FAIL: %h + %h + %b -> got cout=%b sum=%h, expected cout=%b sum=%h",
                     ta, tb, tcin, cout, sum, expected[16], expected[15:0]);
        end
    end
endtask

initial begin
    passed = 0;
    failed = 0;

    // 1) 1-bit full adder: all 8 combinations
    for (i = 0; i < 8; i = i + 1) begin
        {fa_a, fa_b, fa_cin} = i[2:0];
        #1;
        fa_expected = fa_a + fa_b + fa_cin;
        if ({fa_cout, fa_sum} === fa_expected)
            passed = passed + 1;
        else begin
            failed = failed + 1;
            $display("FAIL 1-bit: a=%b b=%b cin=%b -> cout=%b sum=%b",
                     fa_a, fa_b, fa_cin, fa_cout, fa_sum);
        end
    end

    // 2) 16-bit corner cases
    check16(16'h0000, 16'h0000, 1'b0);
    check16(16'h0000, 16'h0000, 1'b1);
    check16(16'hFFFF, 16'h0001, 1'b0);  // carry ripples through all 16 bits
    check16(16'hFFFF, 16'hFFFF, 1'b0);
    check16(16'hFFFF, 16'hFFFF, 1'b1);  // largest possible result
    check16(16'h7FFF, 16'h0001, 1'b0);
    check16(16'h8000, 16'h8000, 1'b0);
    check16(16'h1234, 16'h4321, 1'b0);
    check16(16'hAAAA, 16'h5555, 1'b0);
    check16(16'hAAAA, 16'h5555, 1'b1);  // alternating bits plus carry-in

    // 3) 2000 random tests
    for (i = 0; i < 2000; i = i + 1)
        check16($random, $random, $random);

    $display("passed = %0d, failed = %0d", passed, failed);
    if (failed == 0) $display("ALL TESTS PASSED");
    else             $display("SOME TESTS FAILED");
    $finish;
end

endmodule
