`timescale 1ns/1ps 
module shift_reg_tb; 
reg clk, rst, sin; 
wire [3:0] pout; 
shift_reg dut(.clk(clk), .rst(rst), .sin(sin), .pout(pout)); 
initial begin 
$dumpfile("shift_reg.vcd"); 
$dumpvars(0, shift_reg_tb); 
clk=0; rst=1; sin=0; 
#10 rst=0; 
#10 sin=1; #10 sin=0; #10 sin=1; #10 sin=1; 
#10 sin=0; #10 sin=0; #10 sin=1; #10 sin=0; 
#20 $finish; 
end 
always #5 clk=~clk; 
endmodule 
