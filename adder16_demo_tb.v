module adder16_demo_tb;
reg  [15:0] a, b;
reg         cin;
wire [15:0] sum;
wire        cout;

adder16 DUT (.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));

initial begin
    $dumpfile("adder_demo.vcd");
    $dumpvars(0, adder16_demo_tb);

    a = 16'h0000; b = 16'h0000; cin = 0; #10;  // 0 + 0
    a = 16'h0001; b = 16'h0001; cin = 0; #10;  // 1 + 1
    a = 16'h0005; b = 16'h0003; cin = 0; #10;  // 5 + 3
    a = 16'h0005; b = 16'h0003; cin = 1; #10;  // 5 + 3 + carry-in
    a = 16'h1000; b = 16'h0234; cin = 0; #10;  // 1000 + 234
    a = 16'h00FF; b = 16'h0001; cin = 0; #10;  // carry through 8 bits
    a = 16'h7FFF; b = 16'h0001; cin = 0; #10;  // 7FFF + 1
    a = 16'hFFFF; b = 16'h0001; cin = 0; #10;  // carry through all 16 bits
    a = 16'hFFFF; b = 16'hFFFF; cin = 1; #10;  // largest result
    a = 16'hAAAA; b = 16'h5555; cin = 0; #10;  // alternating bits
    a = 16'hAAAA; b = 16'h5555; cin = 1; #10;  // alternating + carry-in

    $display("demo done");
    $finish;
end

always @(a or b or cin) begin
    #1 $display("a=%h b=%h cin=%b -> sum=%h cout=%b", a, b, cin, sum, cout);
end
endmodule
