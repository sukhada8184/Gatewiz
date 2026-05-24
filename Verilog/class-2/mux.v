module mux (i1,i2,sel,y);
input i1,i2,sel;
output reg y;
always@(*) begin
    case (sel)
        1'b0: y=i1;
        1'b1: y=i2;
    endcase
end
endmodule
