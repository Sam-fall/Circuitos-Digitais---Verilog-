module ff_jk(J, K, CLK, PR, CLR, Q, Q_);

    input J, K, CLK, PR, CLR;
    output reg Q;
    output wire Q_;

    assign Q_ = ~Q;

    always @(posedge CLK or negedge PR, negedge CLR)begin
        if(!CLR)
            Q <= 1'b0;
        else if (!PR)
            Q <= 1'b1;
        else
            case({J, K})
                2'b00: Q <= Q;      
                2'b01: Q <= 1'b0;   
                2'b10: Q <= 1'b1;   
                2'b11: Q <= ~Q;
            endcase
    end
endmodule