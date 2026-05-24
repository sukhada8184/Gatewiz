`timescale 1ps/1ps
`include "smart.v"
module smart_tb ();
    reg dark,bad_air,manual_light,manual_fan;
    wire light;
    wire fan;
    smart_system uut(    
    dark,
    bad_air,
    manual_light,
    manual_fan,
    light,
    fan);
    initial begin
        $dumpfile("smart_tb.vcd");
        $dumpvars(0,smart_tb);
        dark=0;bad_air=0;manual_fan=0;manual_light=0;
        #20 dark=1;bad_air=0;manual_fan=0;manual_light=0;
        #20 dark=0;bad_air=0;manual_fan=0;manual_light=1;#20;
    end
    
endmodule