module half_subtrator(
    input A, B,
    output S, C
);

    wire w1;

    xor n1 (S, A, B);
    not n2 (w1, A);
    and n3 (C, w1, B);

endmodule 