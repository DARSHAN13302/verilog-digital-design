`timescale 1ns/1ps
module seq_det_tb;
  reg clk, rst, in;
  wire detected;
  seq_detector dut(.clk(clk), .rst(rst), .in(in), .detected(detected));

  initial begin
    $dumpfile("sim/seq_det.vcd");
    $dumpvars(0, seq_det_tb);
    clk=0; rst=1; in=0;
    #10 rst=0;
    #10 in=1; #10 in=0; #10 in=1; #10 in=0;
    #10 in=1; #10 in=1; #10 in=0; #10 in=1;
    #10 in=0; #10 $finish;
  end

  always #5 clk=~clk;
endmodule