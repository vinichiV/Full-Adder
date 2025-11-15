`timescale 1ns/1ps
module tb_FullAdder;
  
  //input
  reg [31:0] a;
  reg [31:0] b;
  reg cin;
  //output
  wire [31:0] sum;
  wire cout;
  
  FullAdder32bit uut(.a(a), .b(b), .cin(cin),
                      .sum(sum), .cout(cout));
  
  initial begin
    cin = 1;
    a = 525;
    b = 18171;
    #5
    cin = 0;
    a = 22086;
    b = 14441;
    #5
    cin = 1;
    a = 32'd4294000000;
    b = 967295;
    #20
    $finish;
  end
  
  initial begin
    $monitor("cin = %b | a = %b | b = %b | sum = %b | cout = %b \n cin = %d | a = %d | b = %d | sum = %d | cout = %d", cin, a, b, sum, cout, cin, a, b, sum, cout);
  end
  
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(1, tb_FullAdder);
  end
  
endmodule