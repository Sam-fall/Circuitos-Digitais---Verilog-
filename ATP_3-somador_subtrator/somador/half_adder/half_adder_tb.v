`timescale 1ps/1ps
`include "half_adder.v"

module half_adder_tb;

    reg A;
    reg B;

    wire S;
    wire C;

    half_adder utt (
        .A(A), 
        .B(B), 
        .S(S), 
        .C(C)
    );

    initial begin
        $dumpfile("half_adder.vcd");
        $dumpvars(0, half_adder_tb);

        {A, B} = 2'b00; #20
        {A, B} = 2'b01; #20
        {A, B} = 2'b10; #20
        {A, B} = 2'b11; #20

        $finish;
    end

endmodule