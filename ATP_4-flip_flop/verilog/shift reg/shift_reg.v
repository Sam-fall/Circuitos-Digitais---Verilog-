module ff_d (CLK, D, Q, CLR);

    input CLK, D, CLR;
    output reg Q;

    always @(posedge CLK or negedge CLR) begin
        if(!CLR) begin
            Q = 0; 
        end
        else begin
            Q <= D;
        end
    end

endmodule 

module shift_reg (d, clk, clr, q);

    input d;
    input clk;
    input clr;
    output [3:0]q;

    ff_d n0 (.D(d), .CLK(clk), .CLR(clr), .Q(q[0]));
    ff_d n1 (.D(q[0]), .CLK(clk), .CLR(clr), .Q(q[1]));
    ff_d n2 (.D(q[1]), .CLK(clk), .CLR(clr), .Q(q[2]));
    ff_d n3 (.D(q[2]), .CLK(clk), .CLR(clr), .Q(q[3]));

endmodule

