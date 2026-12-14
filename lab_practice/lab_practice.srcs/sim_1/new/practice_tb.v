`timescale 1ns / 1ps


module practice_tb;
reg t,clk,clr;
wire q;

ttb uut(.t(t),.clk(clk),.clr(clr),.q(q));
always #5 clk = ~clk;

initial begin
    clk =0;
    clr = 1;
    t=0;
    
    #10 clr =0; 
    #10 t = 1;
    #40 t=0;
    #10 $finish;
    
end
endmodule
