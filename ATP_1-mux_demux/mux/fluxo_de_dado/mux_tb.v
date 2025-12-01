`timescale 1ps/1ps 
`include "mux.v"

module mux_tb;

    reg [3:0] in;
    reg s1, s2;
    wire y;
    
    mux uut( .in(in), .s1(s1), .s2(s2), .y(y));

    initial begin
        $dumpfile("mux_tb.vcd");
        $dumpvars(0, mux_tb);

        in[0] = 0; in[1] = 0; in[2] = 0; in[3] = 0; s1 = 0; s2 = 0; #20
        in[0] = 1; in[1] = 0; in[2] = 0; in[3] = 0; s1 = 0; s2 = 0; #20
        in[0] = 0; in[1] = 1; in[2] = 0; in[3] = 0; s1 = 0; s2 = 0; #20
        in[0] = 0; in[1] = 0; in[2] = 1; in[3] = 0; s1 = 0; s2 = 0; #20
        in[0] = 0; in[1] = 0; in[2] = 0; in[3] = 1; s1 = 0; s2 = 0; #20

        in[0] = 0; in[1] = 0; in[2] = 0; in[3] = 0; s1 = 1; s2 = 0; #20
        in[0] = 1; in[1] = 0; in[2] = 0; in[3] = 0; s1 = 1; s2 = 0; #20
        in[0] = 0; in[1] = 1; in[2] = 0; in[3] = 0; s1 = 1; s2 = 0; #20
        in[0] = 0; in[1] = 0; in[2] = 1; in[3] = 0; s1 = 1; s2 = 0; #20
        in[0] = 0; in[1] = 0; in[2] = 0; in[3] = 1; s1 = 1; s2 = 0; #20

        in[0] = 0; in[1] = 0; in[2] = 0; in[3] = 0; s1 = 0; s2 = 1; #20
        in[0] = 1; in[1] = 0; in[2] = 0; in[3] = 0; s1 = 0; s2 = 1; #20
        in[0] = 0; in[1] = 1; in[2] = 0; in[3] = 0; s1 = 0; s2 = 1; #20
        in[0] = 0; in[1] = 0; in[2] = 1; in[3] = 0; s1 = 0; s2 = 1; #20
        in[0] = 0; in[1] = 0; in[2] = 0; in[3] = 1; s1 = 0; s2 = 1; #20

        in[0] = 0; in[1] = 0; in[2] = 0; in[3] = 0; s1 = 1; s2 = 1; #20
        in[0] = 1; in[1] = 0; in[2] = 0; in[3] = 0; s1 = 1; s2 = 1; #20
        in[0] = 0; in[1] = 1; in[2] = 0; in[3] = 0; s1 = 1; s2 = 1; #20
        in[0] = 0; in[1] = 0; in[2] = 1; in[3] = 0; s1 = 1; s2 = 1; #20
        in[0] = 0; in[1] = 0; in[2] = 0; in[3] = 1; s1 = 1; s2 = 1; #20

        $display("Teste finalizado!");
    end


endmodule