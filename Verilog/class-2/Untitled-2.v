`timescale 1ns / 1ns
`default_nettype none

module treasure_mux_tb;

    reg [511:0] vault;  
    reg [5:0] sel;      

    wire [7:0] treasure;

    treasure_mux dut (
        .vault(vault),
        .sel(sel),
        .treasure(treasure)
    );

    initial begin
        vault = {64{8'hFF}}; // Fill all compartments with 8'hFF (255)
        sel = 0; #10; // Select the first compartment
        $display("Time: %0t | sel: %d | treasure: %h", $time, sel, treasure);

        sel = 1; #10; // Select the second compartment
        $display("Time: %0t | sel: %d | treasure: %h", $time, sel, treasure);

        sel = 2; #10; // Select the third compartment
        $display("Time: %0t | sel: %d | treasure: %h", $time, sel, treasure);

        sel = 63; #10; // Select the last compartment
        $display("Time: %0t | sel: %d | treasure: %h", $time, sel, treasure);

        #10 $finish;
    end

endmodule
