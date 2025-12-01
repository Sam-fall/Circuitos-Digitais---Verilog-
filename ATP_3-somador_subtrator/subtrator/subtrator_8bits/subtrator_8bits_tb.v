`timescale 1ps/1ps
`include "subtrator_8bits.v" 

module subtrator_8bit_tb;

    reg [7:0] A;
    reg [7:0] B;

    wire [7:0] S;
    wire Cout;

    subtrator_8bit utt (
        .A(A),
        .B(B),
        .S(S),
        .Cout(Cout)
    );

    initial begin
        $dumpfile("subtrator_8bit.vcd");
        $dumpvars(0, subtrator_8bit_tb);

        A = 8'd0;   B = 8'd0;   #20;
        A = 8'd5;   B = 8'd0;   #20;
        A = 8'd5;   B = 8'd3;   #20;
        A = 8'd10;  B = 8'd20;  #20;
        A = 8'd0;   B = 8'd1;   #20;
        A = 8'd255; B = 8'd0;   #20;
        A = 8'd255; B = 8'd255; #20;
        A = 8'd100; B = 8'd101; #20;

        $finish;
    end

endmodule