`timescale 1ps/1ps
`include "220761_A2_Q1_m.v"
module mux_tb;
reg i1,i2,sel;
wire y;
mux uut(i1,i2,sel,y);
initial begin
    $dumpfile("220761_A2_Q1_m.vcd");
    $dumpvars(0,mux_tb);
    i1=0;i2=1;sel=0;#20;
    i1=1;i2=1;sel=0;#20;
    i1=0;i2=0;sel=1;#20;
    i1=1;i2=1;sel=1;#20;
    $display("Complete");

end
endmodule