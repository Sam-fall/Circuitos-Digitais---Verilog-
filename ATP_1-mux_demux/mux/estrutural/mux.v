module mux (
    input [3:0] in,
    input s1,
    input s2,
    output y);

    wire s1_n, s2_n, and0, and1, and2, and3;

    not a1 (s1_n, s1);
    not a2 (s2_n, s2);

    and a3 (and3, in[3], s1, s2);
    and a4 (and2, in[2], s1, s2_n);
    and a5 (and1, in[1], s1_n, s2);
    and a6 (and0, in[0], s1_n, s2_n);

    or a7 (y, and0, and1, and2, and3);

endmodule