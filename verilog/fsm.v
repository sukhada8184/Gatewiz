module FSM_template(in,clk,rst,z);
parameter Y=32; 
parameter A=4'd0;                                
 parameter B=4'd1;
 parameter C=4'd2;                                      
parameter D=4'd3; 



input in;
input clk,rst;                    
output reg z;                                      
reg [3:0] pstate,nstate; 

always@(posedge clk)
begin                          
if(rst) pstate<=A;                                      
 else 
pstate<=nstate;                                   
 end 

always@(in,pstate)
 begin                              
case(pstate)                                                    
A: begin 
 if (in == 1) nstate = B;
        else if (in == 0) nstate = B;
        else nstate = A;
z<=0;
end  
B: begin 
 if (in == 1) nstate = C;
        else if (in == 0) nstate = C;
        else nstate = A;
z<=0;
end 
C: begin 
 if (in == 1) nstate = D;
        else if (in == 0) nstate = D;
        else nstate = A;
z<=0;
end
D: begin 
 if (in == 1) nstate = C;
        else if (in == 0) nstate = C;
        else nstate = A;
z<=1;
end 


                                              
default:begin nstate<=A;     
z<=0;  
end                                           
endcase                                                    
 end
endmodule

