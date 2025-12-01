`include "shift_reg.v"
`timescale 1ps/1ps

module shift_reg_tb;
    reg D, CLK, CLR;
    wire [3:0]Q;

    shift_reg utt (.d(D), .clk(CLK), .clr(CLR), .q(Q));

    initial begin
        $dumpfile("shift_reg.vcd");
        $dumpvars(0, shift_reg_tb);

        D=1'b0; CLK=1'b0; CLR=1'b0; #20
        D=1'b1; CLK=1'b0; CLR=1'b1; #5
        D=1'b1; CLK=1'b1; CLR=1'b1; #5
        D=1'b0; CLK=1'b0; CLR=1'b1; #10
        D=1'b0; CLK=1'b1; CLR=1'b1; #20
        D=1'b0; CLK=1'b0; CLR=1'b1; #20
        D=1'b0; CLK=1'b1; CLR=1'b1; #20
        D=1'b0; CLK=1'b0; CLR=1'b1; #20
        D=1'b0; CLK=1'b1; CLR=1'b1; #20
        D=1'b0; CLK=1'b0; CLR=1'b1; #20
        D=1'b0; CLK=1'b1; CLR=1'b1; #20
        D=1'b0; CLK=1'b0; CLR=1'b1; #20

        $display("Teste finalizado!");
    end

endmodule