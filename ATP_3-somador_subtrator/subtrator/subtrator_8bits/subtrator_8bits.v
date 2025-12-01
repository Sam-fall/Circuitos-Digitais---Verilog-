module half_subtrator(
    input A, B,
    output S, C
);

    wire w1;

    xor n1 (S, A, B);
    not n2 (w1, A);
    and n3 (C, w1, B);

endmodule 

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

module subtrator_8bit (
    input [7:0] A,
    input [7:0] B,
    output [7:0] S,
    output Cout
);

    wire [6:0] C_internal; 

    half_subtrator hs0 (
        .A(A[0]), 
        .B(B[0]), 
        .S(S[0]), 
        .C(C_internal[0])
    );

    full_subtrator fs1 (
        .A(A[1]), 
        .B(B[1]), 
        .Cin(C_internal[0]), 
        .S(S[1]), 
        .Cout(C_internal[1])
    );

    full_subtrator fs2 (
        .A(A[2]), 
        .B(B[2]), 
        .Cin(C_internal[1]), 
        .S(S[2]), 
        .Cout(C_internal[2])
    );

    full_subtrator fs3 (
        .A(A[3]), 
        .B(B[3]), 
        .Cin(C_internal[2]), 
        .S(S[3]), 
        .Cout(C_internal[3])
    );

    full_subtrator fs4 (
        .A(A[4]), 
        .B(B[4]), 
        .Cin(C_internal[3]), 
        .S(S[4]), 
        .Cout(C_internal[4])
    );

    full_subtrator fs5 (
        .A(A[5]), 
        .B(B[5]), 
        .Cin(C_internal[4]), 
        .S(S[5]), 
        .Cout(C_internal[5])
    );

    full_subtrator fs6 (
        .A(A[6]), 
        .B(B[6]), 
        .Cin(C_internal[5]), 
        .S(S[6]), 
        .Cout(C_internal[6])
    );

    full_subtrator fs7 (
        .A(A[7]), 
        .B(B[7]), 
        .Cin(C_internal[6]), 
        .S(S[7]), 
        .Cout(Cout) 
    );

endmodule