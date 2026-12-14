`timescale 1ns / 1ps

module mux_2(
    input a,b,s,output y
    );
    assign y = s?b:a;
endmodule

module mux_4(input s0,s1,a,b,c,d,output reg y);
    always @(*) begin
           case({s0,s1})
               2'b00: y = a;
               2'b01: y = b;
               2'b10: y = c;
               2'b11: y = d;
             default: y = 0;
            endcase
        end
endmodule    

module half_adder(input a,b,output s,c);
    assign s = a^b;
    assign c =a&b;
endmodule

module full_adder(input a,b,cin,output s,c);
    assign s = a^b^cin;
    assign c = ( a&b)|(b&cin)|(cin&a);
endmodule    

module dff(input d,clk,output reg q);
    always@(posedge clk) begin
        q <= d;
    end
endmodule

module tff(input t,clk,clr,output reg q);
    always@(posedge clk or posedge clr)begin
        if (clr)
            q <= 0;
        else if(t)
            q <= ~q;
        else
            q <= q;
    end
endmodule    
          
module shift_register(input [3:0]d,
    input clk,clr,serial_in,
    output reg [3:0]q);
     always@(posedge clk or posedge clr) begin
            if(clr)
                q <= 4'b0000;
            else
                q <={q[2:0],serial_in};
        end
endmodule   

module up_down_counter(
        input clk,clr,mode,output reg [3:0]count);
        
        always@(posedge clk or posedge clr) begin
            if(clr)
                count <=0;
             else if (mode)
                count <= count +1;
             else
                count <= count -1;
         end
endmodule   

module ring_counter(
    input clk,rst,
    output reg [3:0] q
);
always @(posedge clk or posedge rst) begin
    if(rst)
        q <= 4'b0001;
    else
        q <= {q[2:0],q[3]};
end
endmodule

module johnson_counter(
    input clk,rst,
    output reg [3:0] q
);
always @(posedge clk or posedge rst) begin
    if(rst)
        q <= 4'b0000;
    else
        q <= {q[2:0],~q[3]};
end
endmodule
module johnson_counter(
    input clk,rst,
    output reg [3:0] q
);
always @(posedge clk or posedge rst) begin
    if(rst)
        q <= 4'b0000;
    else
        q <= {q[2:0],~q[3]};
end
endmodule                            
            
                                      