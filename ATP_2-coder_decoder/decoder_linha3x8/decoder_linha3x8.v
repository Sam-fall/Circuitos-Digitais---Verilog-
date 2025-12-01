module decoder_linha3x8 (
    input [2:0] A,
    input EN,
    output reg [7:0] D
);

    always @(*) begin

        case ({EN, A})
            4'b1000: D = 8'b00000001;
            4'b1001: D = 8'b00000010;
            4'b1010: D = 8'b00000100;
            4'b1011: D = 8'b00001000;
            4'b1100: D = 8'b00010000;
            4'b1101: D = 8'b00100000;
            4'b1110: D = 8'b01000000;
            4'b1111: D = 8'b10000000;
            default: D = 8'b00000000;
        endcase
    end

endmodule