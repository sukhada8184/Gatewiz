module smart_system (
    input dark,
    input bad_air,
    input manual_light,
    input manual_fan,
    output light,
    output fan
);

    assign light = dark | manual_light;  // Light on if room is dark or manual override
    assign fan = bad_air | manual_fan;  // Fan on if air is bad or manual override

endmodule
