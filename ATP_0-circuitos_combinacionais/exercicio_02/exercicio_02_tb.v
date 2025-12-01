`timescale 1ps/1ps 
`include "exercicio_02.v"

module exercicio_02_tb;

    reg A, B, C;
    wire S;
    
    exercicio_02 uut(A, B, C, S);

    initial begin
        $dumpfile("exercicio_02.vcd");
        $dumpvars(0, exercicio_02_tb);

        A = 0; B = 0; C = 0; #20;
        A = 0; B = 0; C = 1; #20;
        A = 0; B = 1; C = 0; #20;
        A = 0; B = 1; C = 1; #20;
        A = 1; B = 0; C = 0; #20;
        A = 1; B = 0; C = 1; #20;
        A = 1; B = 1; C = 0; #20;
        A = 1; B = 1; C = 1; #20;

        $display("Teste finalizado!");
    end


endmodule