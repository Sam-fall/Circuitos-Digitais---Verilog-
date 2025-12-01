`timescale 1ps/1ps
`include "bcd2SetSeg.v"

module bcd2SetSeg_tb;

    reg [3:0] In;
    wire [6:0] Out;

    bcd2SetSeg utt (.in(In), .out(Out));

    initial begin
        $dumpfile("bcd2SetSeg.vcd");
        $dumpvars(0, bcd2SetSeg_tb);

        In = 4'b0000; #20
        In = 4'b0001; #20
        In = 4'b0010; #20
        In = 4'b0011; #20
        In = 4'b0100; #20
        In = 4'b0101; #20
        In = 4'b0110; #20
        In = 4'b0111; #20
        In = 4'b1000; #20
        In = 4'b1001; #20
        In = 4'b1010; #20
        In = 4'b1011; #20
        In = 4'b1100; #20
        In = 4'b1101; #20
        In = 4'b1110; #20
        In = 4'b1111; #20

        $finish;
    end

endmodule