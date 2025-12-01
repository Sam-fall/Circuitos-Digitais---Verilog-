
module si_po (
    input CLK,
    input  D,
    input PR,
    input CLR,
    output [3:0] Q,
    output [3:0] Q_
);

    wire w1, w2, w3, w4;
    
    assign w1 = Q[0];
    assign w2 = Q[1];
    assign w3 = Q[2];
    assign w4 = Q[3];

    ff_d ff_d0 (.CLK(CLK), .D(D), .Q(Q[0]), .Q_(Q_[0]), .PR(PR), .CLR(CLR));
    ff_d ff_d1 (.CLK(CLK), .D(w1), .Q(Q[1]), .Q_(Q_[1]), .PR(PR), .CLR(CLR));
    ff_d ff_d2 (.CLK(CLK), .D(w2), .Q(Q[2]), .Q_(Q_[2]), .PR(PR), .CLR(CLR));
    ff_d ff_d3 (.CLK(CLK), .D(w3), .Q(Q[3]), .Q_(Q_[3]), .PR(PR), .CLR(CLR));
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