`timescale 1ps/1ps
`include "fa.v"
module fa_tb;
reg n1,n2,n3,Cin;
wire Sum,Cout;
fa uut(n1,n2,n3,Cin,Sum,Cout);
initial begin
    $dumpfile("fa_tb.vcd");
    $dumpvars(0,fa_tb);
    n1=1;n2=0;n3=0;Cin=0;#20;
    n1=1;n2=1;n3=1;Cin=1;#20;
    $display("Complete");

end
endmodule