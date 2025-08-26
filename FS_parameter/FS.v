module fs(a,b,bin,diff,bar);
	parameter N=14;
	input [N-1:0]a,b;
	input bin;
	output reg [N-1:0]diff;
	output reg bar;

	always@(*) begin
		{bar,diff} = {1'b0,a} - {1'b0,b} - bin;
		end
	endmodule

	
