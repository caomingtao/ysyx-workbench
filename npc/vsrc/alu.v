//alu计算从1加到10
moudle alu(
	input [7:0] a,
	input [7:0] b,
	output [7:0] c,
);
 
assign c=a+b;
endmodule
