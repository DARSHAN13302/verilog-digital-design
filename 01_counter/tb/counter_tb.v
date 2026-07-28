`timescale 1ns/1ps 
module counter_tb; 
reg clk, rst; 
wire [3:0] count; 
counter dut(.clk(clk), .rst(rst), .count(count)); 
initial begin 
$dumpfile("dump.vcd"); 
$dumpvars(0, counter_tb); 
clk = 0; rst = 1; 
#10 rst = 0; 
#100 $finish; 
end 
always #5 clk = ~clk; 
endmodule 
