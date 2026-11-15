module d_ff (
    input clk,
    input rst,
    input d,
    output reg q
);

always @(posedge clk or posedge rst)
begin
    if (rst)
        q <= 1'b0;
    else
        q <= d;
end

endmodule


module piso (
    input clk,
    input rst,
    input load,
    input [3:0] parallel_in,
    output serial_out
);

wire [3:0] q;
wire [3:0] d;


assign d[3] = load ? parallel_in[3] : q[2];
assign d[2] = load ? parallel_in[2] : q[1];
assign d[1] = load ? parallel_in[1] : q[0];
assign d[0] = load ? parallel_in[0] : 1'b0;


d_ff ff3(clk, rst, d[3], q[3]);
d_ff ff2(clk, rst, d[2], q[2]);
d_ff ff1(clk, rst, d[1], q[1]);
d_ff ff0(clk, rst, d[0], q[0]);

assign serial_out = q[3];

endmodule