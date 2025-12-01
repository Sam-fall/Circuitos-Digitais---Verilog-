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