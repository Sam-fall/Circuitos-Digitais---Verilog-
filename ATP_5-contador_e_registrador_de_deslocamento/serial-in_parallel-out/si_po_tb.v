`timescale 1ps/1ps
`include "si_po.v"

module si_po_tb;

    reg CLK;
    reg D;
    reg PR;
    reg CLR;

    wire [3:0] Q;
    wire [3:0] Q_;

    si_po uut ( .CLK(CLK), .D(D), .PR(PR), .CLR(CLR), .Q(Q), .Q_(Q_));

    initial begin
        CLK = 0;
        forever #10 CLK = ~CLK;
    end

    initial begin
        $dumpfile("si_po.vcd");
        $dumpvars(0, si_po_tb);

        // Inicial
        PR = 0; CLR = 0; D = 0;  #25;

        // Ativar CLR (zera tudo)
        CLR = 1; #25;
        CLR = 0; #25;

        // Ativar PR (coloca tudo em 1)
        PR = 1; #25;
        PR = 0; #25;

        // Agora começar deslocamento serial
        // Lembrando: só muda na borda de DESCIDA

        D = 1; #25;   // primeiro bit
        D = 0; #25;   // segundo bit
        D = 1; #25;   // terceiro bit
        D = 1; #25;   // quarto bit

        // Mais alguns shifts
        D = 0; #25;
        D = 1; #25;
        D = 0; #25;

        $finish;
    end

endmodule
