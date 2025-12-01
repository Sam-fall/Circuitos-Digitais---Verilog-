module full_adder (
    input A, B, Cin,
    output S, Cout
);

    wire w1, w2, w3, w4;

    xor n1 (w1, A, B);
    xor n2 (S, w1, Cin);
    and n3 (w2, A, B);
    and n4 (w3, B, Cin);
    and n5 (w4, A, Cin);
    or n6 (Cout, w2, w3, w4);

endmodule