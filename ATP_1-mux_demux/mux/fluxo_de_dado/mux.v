module mux (
    input [3:0] in,
    input s1,
    input s2,
    output y);

  assign y = (~s1 & ~s2 & in[0]) | (s1 & ~s2 & in[1]) | (~s1 & s2 & in[2]) | (s1 & s2 & in[3]);

endmodule