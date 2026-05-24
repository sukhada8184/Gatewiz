module FSM_template(in,clk,rst,z);
parameter Y=32; 
parameter A=4'd0;                                
 parameter B=4'd1;
 parameter C=4'd2;                                      
parameter D=4'd3; 
parameter E=4'd4;
 parameter F=4'd5;                                      
parameter G=4'd6; 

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
 nstate<=(in)?B:A; 
z<=0;
end  
B: begin  nstate<=(in)?C:D;
z<=0;
 end
C: begin  
nstate<=(in)?E:C; 
z<=0;
end
D: begin 
 nstate<=(in)?F:G;
z<=0;
 end

E: begin  
nstate<=(in)?F:A;
z<=(in)?0:1;
 end

F: begin 
 nstate<=(in)?C:A;
z<=(in)?0:1;
 end
G: begin  
nstate<=A;
z<=(in)?1:0;
 end                                                
default: begin nstate<=A;     
z<=0;     
end                                        
endcase                                                    
 end
endmodule