`timescale 1ns/1ns
`include "fsm.v"
module fsm_tb( );

    reg clk, rst, in;
    wire z;
    initial begin
    clk<=0;
    forever #10 clk<=~clk;
    end
    initial begin
    $dumpfile("fsm_tb.vcd");
    $dumpvars(0,fsm_tb);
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
    // in<=1;
    // #20;
    // in<=0;
    // #20;
    // in<=0;
    // #20;
    // in<=0;
    // #20;
    // in<=0;
    // #20;
    $finish;
    end
    FSM_template uut(in,clk,rst,z);
endmodule