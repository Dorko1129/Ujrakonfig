`timescale 1ns / 1ps

module test_tx_ctrl(
    input wire clk,
    input wire clr,
    input wire go,
    input wire tdre,
    output reg ready
);

    reg [1:0] state;
    parameter wtgo = 2'b00, wttdre = 2'b01, load = 2'b10, wtngo = 2'b11;

    always @(posedge clk or posedge clr) begin
        if (clr == 1) begin
            state <= wtgo;
            ready <= 0;
        end else begin
            case (state)
                wtgo: begin
                    ready <= 0;
                    if (go == 0)
                        state <= wtgo;
                    else
                        state <= wttdre;
                end
                wttdre: begin
                    ready <= 0;
                    if (tdre == 0)
                        state <= wttdre;
                    else
                        state <= load;
                end
                load: begin
                    ready <= 1;
                    state <= wtngo;
                end
                wtngo: begin
                    ready <= 0;
                    if (go == 1)
                        state <= wtngo;
                    else
                        state <= wtgo;
                end
            endcase
        end
    end

endmodule
