`timescale 1ns / 1ps

module test_rx_ctrl(
    input wire clk,
    input wire clr,
    input wire rdrf,
    output reg rdrf_clr
);

    reg state;
    parameter wtrdrf = 0, load = 1;

    always @(posedge clk or posedge clr) begin
        if (clr == 1) begin
            state <= wtrdrf;
            rdrf_clr <= 0;
        end else begin
            case (state)
                wtrdrf: begin
                    rdrf_clr <= 0;
                    if (rdrf == 0)
                        state <= wtrdrf;
                    else
                        state <= load;
                end
                load: begin
                    rdrf_clr <= 1;
                    state <= wtrdrf;
                end
            endcase
        end
    end

endmodule
