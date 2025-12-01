`timescale 1ps/1ps 
`include "exercicio_01.v"

module exercicio_01_tb;

    reg A, B;
    wire Sa, Sb;
    
    exercicio_01 uut(A, B, Sa, Sb);

    initial begin
        $dumpfile("exercicio_01.vcd");
        $dumpvars(0, exercicio_01_tb);

        A = 0; B = 0; #20
        A = 0; B = 1; #20
        A = 1; B = 0; #20
        A = 1; B = 1; #20

        $display("Teste finalizado!");
    end


endmodule