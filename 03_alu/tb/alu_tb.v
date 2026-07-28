`timescale 1ns/1ps 
module alu_tb; 
reg [3:0] a, b; 
reg [2:0] op; 
wire [3:0] result; 
alu dut(.a(a), .b(b), .op(op), .result(result)); 
initial begin 
$dumpfile("alu.vcd"); 
$dumpvars(0, alu_tb); 
a=5; b=3; op=0; #10 
op=1; #10 op=2; #10 op=3; #10 
op=4; #10 op=5; #10 op=6; #10 op=7; #10 
a=10; b=2; op=0; #10 op=1; #10 
$finish; 
end 
endmodule 
