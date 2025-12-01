`timescale 1ps/1ps 
`include "exercicio_03.v"

module exercicio_03_tb;

    reg A, B, C, D;
    wire S;
    
    exercicio_03 uut(A, B, C, D, S);

    initial begin
        $dumpfile("exercicio_03.vcd");
        $dumpvars(0, exercicio_03_tb);

        A = 0; B = 0; C = 0; D = 0; #20;
        A = 0; B = 0; C = 0; D = 1; #20;
        A = 0; B = 0; C = 1; D = 0; #20;
        A = 0; B = 0; C = 1; D = 1; #20;
        A = 0; B = 1; C = 0; D = 0; #20;
        A = 0; B = 1; C = 0; D = 1; #20;
        A = 0; B = 1; C = 1; D = 0; #20;
        A = 0; B = 1; C = 1; D = 1; #20;
        A = 1; B = 0; C = 0; D = 0; #20;
        A = 1; B = 0; C = 0; D = 1; #20;
        A = 1; B = 0; C = 1; D = 0; #20;
        A = 1; B = 0; C = 1; D = 1; #20;
        A = 1; B = 1; C = 0; D = 0; #20;
        A = 1; B = 1; C = 0; D = 1; #20;
        A = 1; B = 1; C = 1; D = 0; #20;
        A = 1; B = 1; C = 1; D = 1; #20;


        $display("Teste finalizado!");
    end


endmodule