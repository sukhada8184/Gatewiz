`timescale 1ns/1ns
`include "counter.v"  // Include the counter module

module counter_tb;

reg clk, reset;         // Clock and reset inputs
wire [3:0] q;           // 4-bit output from the counter

// Clock generation
initial begin
    clk <= 0;           // Initialize clock to 0
end

always begin
    #5 clk = ~clk;      // Toggle clock every 5ns (10ns period)
end

// Instantiate the counter module
counter uut (
    .clk(clk),
    .reset(reset),
    .q(q)
);

// Stimulus for testing
initial begin
    $dumpfile("counter_tb.vcd");  // Dump waveform file
    $dumpvars(0, counter_tb);     // Dump all variables for the testbench

    reset <= 1;  // Apply reset
    #15;         // Hold reset for some time
    reset <= 0;  // Release reset

    #100;        // Run the counter for 100ns

    reset <= 1;  // Apply reset again
    #10;         // Hold reset
    reset <= 0;  // Release reset

    #50;         // Run for some more time
    $finish;     // End simulation
end

endmodule