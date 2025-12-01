`timescale 1ps/1ps
`include "somador_8bits.v" 

module somador_8bits_tb;

    reg [7:0] A;
    reg [7:0] B;
    reg Cin;

    wire [7:0] S;
    wire Cout;

    adder_8bit utt (
        .A(A),
        .B(B),
        .Cin(Cin),
        .S(S),
        .Cout(Cout)
    );

    initial begin
        $dumpfile("somador_8bits.vcd");
        $dumpvars(0, somador_8bits_tb);

        A = 8'd0;   B = 8'd0;   Cin = 1'b0; #20;
        A = 8'd0;   B = 8'd0;   Cin = 1'b1; #20;
        A = 8'd5;   B = 8'd10;  Cin = 1'b0; #20;
        A = 8'd1;   B = 8'd254; Cin = 1'b1; #20;
        A = 8'd255; B = 8'd1;   Cin = 1'b0; #20;
        A = 8'd85;  B = 8'd170; Cin = 1'b0; #20;
        A = 8'd255; B = 8'd255; Cin = 1'b1; #20;

        $finish;
    end

endmodule