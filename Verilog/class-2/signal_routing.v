module signal_routing (
    input [99:0]data_in,
    input c,
    output reg [99:0]out1,
    output reg [99:0]out2
);
always@(*)begin
    out1= c? 100'b0:data_in;
    out2=c?data_in:100'b0;
end
    
endmodule