`timescale 1ps/1ps
`include "jkff.v"
module jkff_tb;
reg [1:0]JK;
reg CLK=0;
wire Q;
wire Qbar;

jkff uut(JK,CLK,Q,Qbar);
initial begin
    CLK<=0;
end
always begin
  CLK=~CLK;
  #10;
end
initial begin
  $dumpfile("jkff_tb.vcd");
  $dumpvars(0,jkff_tb);
  JK=2'b00;#40;
  JK=2'b01;#40;

  JK=2'b10;#40;
  JK=2'b11;#40;
  $finish;
  $display("Done");
end
  
endmodule