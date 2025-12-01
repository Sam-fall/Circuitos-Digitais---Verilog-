`timescale 1ps/1ps
`include "full_subtrator.v"

module full_subtrator_tb;

    reg A;
    reg B;
    reg Cin;

    wire S;
    wire Cout;

    full_subtrator utt (
        .A(A),
        .B(B),
        .Cin(Cin),
        .S(S),
        .Cout(Cout)
    );

    initial begin
        $dumpfile("full_subtrator.vcd");
        $dumpvars(0, full_subtrator_tb);

        {A, B, Cin} = 3'b000; #20
        {A, B, Cin} = 3'b001; #20
        {A, B, Cin} = 3'b010; #20
        {A, B, Cin} = 3'b011; #20
        {A, B, Cin} = 3'b100; #20
        {A, B, Cin} = 3'b101; #20
        {A, B, Cin} = 3'b110; #20
        {A, B, Cin} = 3'b111; #20

        $finish;
    end

endmodule