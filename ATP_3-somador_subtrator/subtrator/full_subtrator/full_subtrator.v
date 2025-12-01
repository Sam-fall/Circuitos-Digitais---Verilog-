module full_subtrator (
    input A, B, Cin,
    output S, Cout
);

    wire w1, w2, w3, w4, w5;

    xor n1 (w1, A, B);
    xor n2 (S, w1, Cin);
    not n3 (w2, A);
    and n4 (w3, w2, B);
    and n5 (w4, B, Cin);
    and n6 (w5, w2, Cin);
    or n7 (Cout, w3, w4, w5);

endmodule