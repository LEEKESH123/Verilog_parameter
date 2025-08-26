`include "fa_par.v"
module tb;
	parameter N=4;
	reg[N-1:0]a,b;
	reg cin;
	wire [N-1:0]sum;
	wire carry;

fa#(.N(N)) dut(a,b,cin,sum,carry);
	initial begin
	repeat (5) begin
	{a,b,cin} = $urandom;
	#1;
	$display("a=%b b=%b cin=%b sum=%b carry=%b",a,b,cin,sum,carry);
	end
	end
endmodule

//# End time: 15:35:06 on Aug 26,2025, Elapsed time: 0:00:00
//# Errors: 0, Warnings: 0
//# End time: 15:35:09 on Aug 26,2025, Elapsed time: 0:06:51
//# Errors: 0, Warnings: 0
//# vsim tb 
//# Start time: 15:35:09 on Aug 26,2025
//# Loading work.tb
//# Loading work.fa
//# a=1101 b=1100 cin=0 sum=1001 carry=1
//# a=0001 b=0011 cin=0 sum=0100 carry=0
//# a=1011 b=0011 cin=0 sum=1110 carry=0
//# a=1101 b=1011 cin=0 sum=1000 carry=1
//# a=0110 b=0011 cin=0 sum=1001 carry=0
