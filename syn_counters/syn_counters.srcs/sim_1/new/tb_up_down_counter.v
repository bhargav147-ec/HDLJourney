`timescale 1ns/1ps

module tb_up_down_counter;

reg clk;
reg reset;
reg up_down;

wire [2:0] count;

// DUT instantiation
up_down_counter uut (
    .clk(clk),
    .reset(reset),
    .up_down(up_down),
    .count(count)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Test sequence
initial begin

    // Initialize inputs
    reset = 1;
    up_down = 1;

    // Apply reset
    #10;
    reset = 0;

    // UP counting: 0 to 7
    up_down = 1;
    repeat(10) @(posedge clk);

    // DOWN counting: 7 to 0
    up_down = 0;
    repeat(10) @(posedge clk);

    // Finish simulation
    #10;
    $finish;
end

// Monitor output
initial begin
    $monitor("Time=%0t | Reset=%b | Mode=%b | Count=%b (%0d)",
              $time, reset, up_down, count, count);
end

endmodule