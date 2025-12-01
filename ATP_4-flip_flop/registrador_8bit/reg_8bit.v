
module reg_8bit (
    input CLK,
    input [7:0] D,
    input PR,
    input CLR,
    output [7:0] Q,
    output [7:0] Q_
);

    genvar i;
    generate
        for (i = 0; i < 8; i = i + 1) begin : ff_loop
            ff_d ff_d (.CLK(CLK), .D(D[i]), .Q(Q[i]), .Q_(Q_[i]), .PR(PR), .CLR(CLR));
        end
    endgenerate

endmodule

module ff_d (CLK, D, Q, Q_, PR, CLR);

    input CLK, D, CLR, PR;
    output reg Q;
    output wire Q_;

    assign Q_ = ~Q;

    always @(negedge CLK or posedge CLR or posedge PR) begin
        if(CLR) begin
            Q <= 0; 
        end else if(PR) begin
            Q <= 1;
        end else begin
            Q <= D;
        end
    end

endmodule 