`timescale 1ns/1ns
`include "fsm2.v"
module fsm2_tb( );

    reg clk, rst, in;
    wire out;
    initial begin
    clk<=0;
    forever #10 clk<=~clk;
    end
    initial begin
        $dumpfile("fsm2_tb.vcd");
  $dumpvars(0,fsm2_tb);
    rst<=1;
    #20;
    rst<=0;
    in<=1;
    #20;
    in<=1;
    #20;
    in<=1;
    #20;
    in<=0;
    #20
    in<=1;
    #400;
    $finish;
    end
    FSM_template uut(in,clk,rst,out);
endmodule