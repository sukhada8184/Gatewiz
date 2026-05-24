module FSM_template(
    input in,
    input clk, rst,                    
    output reg out
);                                      



parameter  S0 = 2'b00;  // Initial state
parameter    S1 = 2'b01;  // One bit matched (either 1 or 0)
parameter    S2 = 2'b10;  // Two consecutive bits matched
 parameter   S3 = 2'b11;
reg [1:0] pstate, nstate;

// State transition
always @(posedge clk or posedge rst) begin                          
    if (rst) 
        pstate <= S0; // Reset state
    else 
        pstate <= nstate; // Move to next state
end

// Next state logic
always @(*) begin
    case (pstate)  
        S0: begin  
            if (in == 1) 
                nstate = S1; // Start detecting "111"
            else if (in == 0) 
                nstate = S1; // Start detecting "000"
            else 
                nstate = S0; // Stay in initial state
            out = 0;
        end
        
        S1: begin  
            if (in == 1) 
                nstate = S2; // Continue detecting "111"
            else if (in == 0) 
                nstate = S2; // Continue detecting "000"
            else 
                nstate = S0; // Reset
            out = 0;
        end
        
        S2: begin  
            if (in == 1) 
                nstate = S3; // Final state for "111"
            else if (in == 0) 
                nstate = S3; // Final state for "000"
            else 
                nstate = S0; // Reset
            out = 0;
        end
        
        S3: begin 
            out = 1; // Detected "111" or "000"
            if (in == 1) 
                nstate = S2; // Allow overlap for "1111"
            else if (in == 0) 
                nstate = S2; // Allow overlap for "0000"
            else 
                nstate = S0; // Reset
        end
        
        default: begin 
            nstate = S0;     
            out = 0;     
        end
    endcase
end

endmodule
