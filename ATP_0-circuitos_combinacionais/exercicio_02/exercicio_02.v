module exercicio_02(A, B, C, S);

    input A, B, C;
    output S;

    assign S = A | ~A & B | ~A & ~B & C;

endmodule 