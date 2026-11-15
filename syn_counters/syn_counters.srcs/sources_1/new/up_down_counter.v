module up_down_counter (
    input clk,
    input reset,
    input up_down,       // 1 = UP, 0 = DOWN
    output reg [2:0] count
);

always @(posedge clk) begin
    if (reset)
        count <= 3'b000;
    else if (up_down)
        count <= count + 1'b1;
    else
        count <= count - 1'b1;
end

endmodule