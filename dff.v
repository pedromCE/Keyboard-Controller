module dff(
    input wire d,
    input wire GClock,
    input wire GReset,
    output reg q
);

    always @(posedge GClock or posedge GReset)
    begin
        if (GReset)
            q <= 1'b0;
        else
            q <= d;
    end

endmodule
