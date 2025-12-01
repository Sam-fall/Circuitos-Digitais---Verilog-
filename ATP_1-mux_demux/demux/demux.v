module demux(input S1, input S2, input D, output Y0, output Y1, output Y2, output Y3);
    
    wire S1_n, S2_n;
    
    not a1 (S1_n, S1);
    not a2 (S2_n, S2);

    and b1 (Y0, S1_n, S2_n, D);
    and b2 (Y1, S1, S2_n, D);
    and b3 (Y2, S1_n, S2, D);
    and b4 (Y3, S1, S2, D);
    
endmodule