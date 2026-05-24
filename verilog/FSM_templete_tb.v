`timescale 1ps/1ps
`include "FSM_templete.v"
module FSM_templete_tb();

    reg clk, rst, in;
    wire z;
    initial begin
    clk<=0;
    forever #10 clk<=~clk;
    end
    initial begin
    $dumpfile("FSM_templete_tb.vcd");
    $dumpvars(0,FSM_templete_tb);
    rst<=1;
    #20;
    rst<=0;
    in<=1;
    #20;
    in<=0;
    #20;
    in<=1;
    #20;
    in<=0;
    
    #400;
    $finish;
    end
    FSM_template uut(in,clk,rst,z);
endmodule