`timescale 1ps/1ps
`include "signal_routing.v"
module signal_routing_tb;
reg [99:0]data_in;
reg c;
wire [99:0]out1,out2;
signal_routing uut(data_in,c,out1,out2);
initial begin
    $dumpfile("signal_routing_tb.vcd");
    $dumpvars(0,signal_routing_tb);
    data_in=100'd2;c=0;#10;
    data_in=100'd3;c=1;#10;
   
    $display("Complete");
end
endmodule