module exercicio_01 (A, B, Sa, Sb);

    input A, B;
    output Sa, Sb;

    assign Sa = A;
    assign Sb = ~A & B;

endmodule