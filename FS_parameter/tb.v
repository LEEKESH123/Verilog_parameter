`include "FS.v"
module tb;
	parameter N = 14;
	reg [N-1:0]a,b;
	reg bin;
	wire [N-1:0]diff;
	wire bar;

	 fs#(.N(N)) dut (a,b,bin,diff,bar);
	 initial begin
	 repeat (5) begin
	 {a,b,bin} = $random;
	 #1;
	 $display("%4t : a=%b b=%b bin=%b diff=%b bar=%b",$time,a,b,bin,diff,bar);
	 end
	 end
endmodule

//# End time: 16:04:55 on Aug 26,2025, Elapsed time: 0:00:00
//# Errors: 0, Warnings: 0
//# End time: 16:04:59 on Aug 26,2025, Elapsed time: 0:05:56
//# Errors: 1, Warnings: 0
//# vsim tb 
//# Start time: 16:04:59 on Aug 26,2025
//# Loading work.tb
//# Loading work.fs
//#    1 : a=10010000101010 b=01101010010010 bin=0 diff=00100110011000 bar=0
//#    2 : a=00000100010010 b=10111101000000 bin=1 diff=01000111010001 bar=1
//#    3 : a=00100100001001 b=10101100000100 bin=1 diff=01111000000100 bar=1
//#    4 : a=10001111100000 b=10101100110001 bin=1 diff=11100010101110 bar=1
//#    5 : a=00110101110010 b=11110110000110 bin=1 diff=00111111101011 bar=1
