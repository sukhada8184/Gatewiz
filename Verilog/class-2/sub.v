module sub (
    input A,
    input B,
    output reg D,
    output reg Bor
);
always@(*)begin
    D=A^B;
    if (A==0 & B==1) begin
        Bor=1;
    end
    else begin
        Bor=0;
    end
end
endmodule