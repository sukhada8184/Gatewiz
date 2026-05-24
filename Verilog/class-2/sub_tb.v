`timescale 1ps/1ps
`include "sub.v"
module sub_tb;
reg A,B;
wire D,Bor;
sub uut(A,B,D,Bor);
initial begin
    $dumpfile("sub_tb.vcd");
    $dumpvars(0,sub_tb);
    A=0;B=1;#20;
    A=1;B=1;#20;
    A=1;B=0;#20;
    $display("Complete");
end

endmodule