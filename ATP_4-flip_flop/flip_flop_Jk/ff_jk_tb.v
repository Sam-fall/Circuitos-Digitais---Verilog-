`timescale 1ps/1ps
`include "ff_jk.v"

module ff_jk_tb;

    reg J, K, CLK, PR, CLR;
    wire Q, Q_;

    ff_jk utt (
        .J(J),
        .K(K),
        .CLK(CLK),
        .PR(PR),
        .CLR(CLR),
        .Q(Q),
        .Q_(Q_)
    );

    initial begin
        $dumpfile("ff_jk.vcd");
        $dumpvars(0, ff_jk_tb);

        // Valores iniciais
        J = 0; K = 0;
        PR = 1; CLR = 1;
        CLK = 0;  #20;

        // ---- Teste de clear assíncrono ----
        CLR = 0; #20;
        CLR = 1; #20;

        // ---- Teste de preset assíncrono ----
        PR = 0; #20;
        PR = 1; #20;

        // ---- Teste JK clássico ----

        // Hold 00
        J = 0; K = 0;
        CLK = 1; #20;
        CLK = 0; #20;

        // Reset 01
        J = 0; K = 1;
        CLK = 1; #20;
        CLK = 0; #20;

        // Set 10
        J = 1; K = 0;
        CLK = 1; #20;
        CLK = 0; #20;

        // Toggle 11 (3 vezes)
        J = 1; K = 1;
        CLK = 1; #20;
        CLK = 0; #20;

        CLK = 1; #20;
        CLK = 0; #20;

        CLK = 1; #20;
        CLK = 0; #20;

        // ---- Teste assíncrono CLR e PR ----
        CLR = 0; #20;
        CLR = 1; #20;

        PR = 0; #20;
        PR = 1; #20;

        $finish;
    end

endmodule
