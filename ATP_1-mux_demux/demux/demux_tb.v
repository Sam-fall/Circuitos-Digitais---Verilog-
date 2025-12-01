`timescale 1ps/1ps
`include "demux.v"

module demux_tb;
    reg s1, s2, d;
    wire y0, y1, y2, y3;

    demux uut (.S1(s1), .S2(s2), .D(d), .Y0(y0), .Y1(y1), .Y2(y2), .Y3(y3));

    initial begin
        $dumpfile("demux_tb.vcd");
        $dumpvars(0, demux_tb);

        {s2, s1} = 2'b00; d = 0; #20
        d = 1; #20
        {s2, s1} = 2'b01; d = 0; #20
        d = 1; #20
        {s2, s1} = 2'b10; d = 0; #20
        d = 1; #20
        {s2, s1} = 2'b11; d = 0; #20
        d = 1; #20

        $finish;

    end

endmodule 