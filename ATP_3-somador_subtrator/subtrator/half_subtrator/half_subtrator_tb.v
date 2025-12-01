`timescale 1ps/1ps
`include "half_subtrator.v"

module half_subtrator_tb;

    reg A;
    reg B;

    wire S;
    wire C;

    half_subtrator utt (
        .A(A), 
        .B(B), 
        .S(S), 
        .C(C)
    );

    initial begin
        $dumpfile("half_subtrator.vcd");
        $dumpvars(0, half_subtrator_tb);

        {A, B} = 2'b00; #20
        {A, B} = 2'b01; #20
        {A, B} = 2'b10; #20
        {A, B} = 2'b11; #20

        $finish;
    end

endmodule