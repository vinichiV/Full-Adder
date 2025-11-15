module FullAdder (input a, input b, input cin, output sum, output cout);
  
  assign sum = a ^ b ^ cin;
  assign cout = (a & b) | (cin & (a ^ b));
  
endmodule

module FullAdder4bit
  (input [3:0] a,
   input [3:0] b,
   input cin,
   output [3:0] sum,
   output cout);
  
  reg [3:0] sub_sum;
  reg [3:0] sub_cout;
  
  FullAdder fa0(.a(a[0]), .b(b[0]), .cin(cin), .sum(sub_sum[0]), .cout(sub_cout[0]));
  FullAdder fa1(.a(a[1]), .b(b[1]), .cin(sub_cout[0]), .sum(sub_sum[1]), .cout(sub_cout[1]));
  FullAdder fa2(.a(a[2]), .b(b[2]), .cin(sub_cout[1]), .sum(sub_sum[2]), .cout(sub_cout[2]));
  FullAdder fa3(.a(a[3]), .b(b[3]), .cin(sub_cout[2]), .sum(sub_sum[3]), .cout(sub_cout[3]));
   
  assign sum = sub_sum;
  assign cout = sub_cout[3];
  
endmodule

module FullAdder16bit
  (input [15:0] a,
   input [15:0] b,
   input cin,
   output [15:0] sum,
   output cout);
  
  reg [15:0] sub_sum;
  reg [3:0] sub_cout;
  
  FullAdder4bit fa0(.a(a[3:0]), .b(b[3:0]), .cin(cin), .sum(sub_sum[3:0]), .cout(sub_cout[0]));
  FullAdder4bit fa1(.a(a[7:4]), .b(b[7:4]), .cin(sub_cout[0]), .sum(sub_sum[7:4]), .cout(sub_cout[1]));
  FullAdder4bit fa2(.a(a[11:8]), .b(b[11:8]), .cin(sub_cout[1]), .sum(sub_sum[11:8]), .cout(sub_cout[2]));
  FullAdder4bit fa3(.a(a[15:12]), .b(b[15:12]), .cin(sub_cout[2]), .sum(sub_sum[15:12]), .cout(sub_cout[3]));
  
  assign sum = sub_sum;
  assign cout = sub_cout[3];
  
endmodule

module FullAdder32bit
  (input [31:0] a,
   input [31:0] b,
   input cin,
   output [31:0] sum,
   output cout);
  
  reg [31:0] sub_sum;
  reg [1:0] sub_cout;
  
  FullAdder16bit fa0(.a(a[15:0]), .b(b[15:0]), .cin(cin), .sum(sub_sum[15:0]), .cout(sub_cout[0]));
  FullAdder16bit fa1(.a(a[31:16]), .b(b[31:16]), .cin(sub_cout[0]), .sum(sub_sum[31:16]), .cout(sub_cout[1]));
  
  assign sum = sub_sum;
  assign cout = sub_cout[1];
  
endmodule