`timescale 1ps/1ps
`include "decoder_linha3x8.v"

module decoder_linha3x8_tb;

    reg [2:0] A_tb;
    reg       EN_tb;
    wire [7:0] D_tb;

    decoder_linha3x8 utt (
        .A(A_tb), 
        .EN(EN_tb), 
        .D(D_tb)
    );

    initial begin
        $dumpfile("decoder_linha3x8.vcd");
        $dumpvars(0, decoder_linha3x8_tb);

        EN_tb = 1'b0;
        A_tb  = 3'b000; #20
        A_tb  = 3'b101; #20
        A_tb  = 3'b111; #20

        EN_tb = 1'b1;
        A_tb  = 3'b000; #20
        A_tb  = 3'b001; #20
        A_tb  = 3'b010; #20
        A_tb  = 3'b011; #20
        A_tb  = 3'b100; #20
        A_tb  = 3'b101; #20
        A_tb  = 3'b110; #20
        A_tb  = 3'b111; #20

        EN_tb = 1'b0;
        A_tb  = 3'b100; #20

        $finish;
    end

endmodule