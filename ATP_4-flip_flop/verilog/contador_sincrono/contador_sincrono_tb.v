module ff_t (T, CLK, CLR, PR, Q);

    input T, CLR, CLK, PR;
    output reg Q;

    always @(posedge CLK or negedge CLR or negedge PR) begin
        if(!CLR) 
            Q = 0;
        else if(!PR) begin
            Q = 1;
        end else begin
            Q <= (~Q);
        end

    end

endmodule