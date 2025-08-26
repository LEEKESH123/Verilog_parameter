//paramenter full adder 
module fa #(parameter N = 4)(
    input  [N-1:0] a, b,
    input          cin,
    output reg [N-1:0] sum,
    output reg         carry
);
    always @(*) begin
        {carry, sum} = a + b + cin;
    end
endmodule

