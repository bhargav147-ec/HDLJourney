module piso_tb;

reg clk;
reg rst;
reg load;
reg [3:0] parallel_in;
wire serial_out;


piso uut (
    .clk(clk),
    .rst(rst),
    .load(load),
    .parallel_in(parallel_in),
    .serial_out(serial_out)
);


initial begin
    clk = 0;
    forever #5 clk = ~clk;
end


initial begin

    rst = 1;
    load = 0;
    parallel_in = 4'b0000;

    #10;
    rst = 0;

    
    load = 1;
    parallel_in = 4'b1011;

    #10;

    
    load = 0;

    #10;
    #10;
    #10;
    #10;

    load = 1;
    parallel_in = 4'b1100;

    #10;
    load = 0;

    #40;

    $finish;
end

initial begin
    $monitor("Time=%0t | CLK=%b | RST=%b | LOAD=%b | PIN=%b | SOUT=%b",
             $time, clk, rst, load, parallel_in, serial_out);
end

endmodule