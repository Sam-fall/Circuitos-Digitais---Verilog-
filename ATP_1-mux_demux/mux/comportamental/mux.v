module mux (
    input [3:0] in,
    input s1,
    input s2,
    output reg y);

    always @(*) begin
        case({s2,s1})
            2'b00: y <= in[0];
            2'b01: y <= in[1];
            2'b10: y <= in[2];
            2'b11: y <= in[3];
        endcase
    end

endmodule