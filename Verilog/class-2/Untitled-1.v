`timescale 1ns / 1ns
`default_nettype none

module signal_router_tb;

    reg control;
    reg [99:0] data_in;

    wire [99:0] out1;
    wire [99:0] out2;

    signal_router dut (
        .control(control),
        .data_in(data_in),
        .out1(out1),
        .out2(out2)
    );

    initial begin

        $display("Time\tControl\tData_in\t\t\t\t\t\tOut1\t\t\t\t\t\tOut2");

        control = 0; data_in = 100'hAAAAAAAAAAAAAAAAAAAAAAAAA; #10;
        $display("%0t\t%b\t%h\t%h\t%h", $time, control, data_in, out1, out2);

        control = 1; data_in = 100'h5555555555555555555555555; #10;
        $display("%0t\t%b\t%h\t%h\t%h", $time, control, data_in, out1, out2);

        control = 0; data_in = 100'hFFFFFFFFFFFFFFFFFFFFFFFFF; #10;
        $display("%0t\t%b\t%h\t%h\t%h", $time, control, data_in, out1, out2);

        #10 $finish;
    end

endmodule