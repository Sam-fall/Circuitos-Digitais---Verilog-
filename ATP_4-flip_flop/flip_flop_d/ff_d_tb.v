`timescale 1ps/1ps
`include "ff_d.v"

module ff_d_tb;

    reg CLK;
    reg D;
    reg PR;
    reg CLR;

    wire Q;
    wire Q_;

    ff_d dut(
        .CLK(CLK),
        .D(D),
        .PR(PR),
        .CLR(CLR),
        .Q(Q),
        .Q_(Q_)
    );

    // Clock 10ps período
    initial begin
        CLK = 0;
        forever #5 CLK = ~CLK;
    end

    initial begin
        $dumpfile("ff_d.vcd");
        $dumpvars(0, ff_d_tb);

        // Inicial
        D = 0; PR = 0; CLR = 0; #20;

        // Testa preset
        PR = 1; #20;
        PR = 0; #20;

        // Testa clear
        CLR = 1; #20;
        CLR = 0; #20;

        // Testa dados com borda de descida
        D = 1; #20;
        D = 0; #20;
        D = 1; #20;

        // Testa PR e CLR (CLR tem prioridade)
        PR = 1; CLR = 1; #20;
        CLR = 0; PR = 0; #20;

        $finish;
    end

endmodule
