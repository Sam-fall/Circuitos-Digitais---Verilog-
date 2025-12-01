`timescale 1ps/1ps
`include "reg_8bit.v"

module reg_8bit_tb;

    reg CLK;
    reg [7:0] D;
    reg PR, CLR;
    wire [7:0] Q, Q_;

    reg_8bit uut (
        .CLK(CLK),
        .D(D),
        .PR(PR),
        .CLR(CLR),
        .Q(Q),
        .Q_(Q_)
    );

    // Gera clock
    initial begin
        CLK = 0;
        forever #10 CLK = ~CLK;  // período = 20 ps
    end

    initial begin
        $dumpfile("reg_8bit.vcd");
        $dumpvars(0, reg_8bit_tb);

        // Inicial
        PR = 0; CLR = 0; D = 8'h00;  #25;

        // Clear ativo
        CLR = 1; #25;
        CLR = 0; #25;

        // Preset ativo
        PR = 1; #25;
        PR = 0; #25;

        // Carrega valores com borda de descida
        D = 8'b10101010; #25;
        D = 8'b11110000; #25;
        D = 8'b00001111; #25;
        D = 8'b01010101; #25;

        $finish;
    end

endmodule
