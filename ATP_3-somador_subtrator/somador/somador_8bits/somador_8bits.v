module half_adder(
    input A, B,
    output S, C
);

    xor n1 (S, A, B);
    and n2 (C, A, B);

endmodule 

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

module adder_8bit (
    input [7:0] A,
    input [7:0] B,
    input Cin,
    output [7:0] S,
    output Cout
);

    wire [6:0] C_internal; 

    full_adder fa0 (
        .A(A[0]), 
        .B(B[0]), 
        .Cin(Cin), 
        .S(S[0]), 
        .Cout(C_internal[0])
    );

    full_adder fa1 (
        .A(A[1]), 
        .B(B[1]), 
        .Cin(C_internal[0]), 
        .S(S[1]), 
        .Cout(C_internal[1])
    );

    full_adder fa2 (
        .A(A[2]), 
        .B(B[2]), 
        .Cin(C_internal[1]), 
        .S(S[2]), 
        .Cout(C_internal[2])
    );

    full_adder fa3 (
        .A(A[3]), 
        .B(B[3]), 
        .Cin(C_internal[2]), 
        .S(S[3]), 
        .Cout(C_internal[3])
    );

    full_adder fa4 (
        .A(A[4]), 
        .B(B[4]), 
        .Cin(C_internal[3]), 
        .S(S[4]), 
        .Cout(C_internal[4])
    );

    full_adder fa5 (
        .A(A[5]), 
        .B(B[5]), 
        .Cin(C_internal[4]), 
        .S(S[5]), 
        .Cout(C_internal[5])
    );

    full_adder fa6 (
        .A(A[6]), 
        .B(B[6]), 
        .Cin(C_internal[5]), 
        .S(S[6]), 
        .Cout(C_internal[6])
    );

    full_adder fa7 (
        .A(A[7]), 
        .B(B[7]), 
        .Cin(C_internal[6]), 
        .S(S[7]), 
        .Cout(Cout) 
    );

endmodule