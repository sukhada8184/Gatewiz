module counter(
    input clk,          // Clock input
    input reset,        // Asynchronous reset input
    output reg [3:0] q  // 4-bit output
);
    always @(posedge clk or posedge reset) begin
        if (reset)
            q <= 4'b0000; // Reset counter to 0
        else
            q <= q + 1;   // Increment counter
    end
endmodule