`timescale 1ns / 1ps

module clkdiv(
    input wire clk,
    input wire clr,
    output wire clk190,
    output wire clk25
);

    reg [18:0] q;

    always @(posedge clk or posedge clr) begin
        if (clr == 1)
            q <= 19'd0;
        else
            q <= q + 19'd1;
    end

    assign clk25 = q[1];
    assign clk190 = q[18];

endmodule
