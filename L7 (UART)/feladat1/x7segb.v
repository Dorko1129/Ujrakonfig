`timescale 1ns / 1ps

module x7segb(
    input wire [15:0] x,
    input wire cclk,
    input wire clr,
    output reg [6:0] a_to_g,
    output reg [3:0] an,
    output wire dp
);

    reg [1:0] s;
    reg [3:0] digit;

    assign dp = 1'b1;

    always @(posedge cclk or posedge clr) begin
        if (clr == 1)
            s <= 2'b00;
        else
            s <= s + 2'b01;
    end

    always @(*) begin
        case (s)
            2'b00: begin
                digit = x[3:0];
                an = 4'b1110;
            end
            2'b01: begin
                digit = x[7:4];
                an = 4'b1101;
            end
            2'b10: begin
                digit = x[11:8];
                an = 4'b1011;
            end
            2'b11: begin
                digit = x[15:12];
                an = 4'b0111;
            end
        endcase
    end

    always @(*) begin
        case (digit)
            4'h0: a_to_g = 7'b0000001;
            4'h1: a_to_g = 7'b1001111;
            4'h2: a_to_g = 7'b0010010;
            4'h3: a_to_g = 7'b0000110;
            4'h4: a_to_g = 7'b1001100;
            4'h5: a_to_g = 7'b0100100;
            4'h6: a_to_g = 7'b0100000;
            4'h7: a_to_g = 7'b0001111;
            4'h8: a_to_g = 7'b0000000;
            4'h9: a_to_g = 7'b0000100;
            4'hA: a_to_g = 7'b0001000;
            4'hB: a_to_g = 7'b1100000;
            4'hC: a_to_g = 7'b0110001;
            4'hD: a_to_g = 7'b1000010;
            4'hE: a_to_g = 7'b0110000;
            4'hF: a_to_g = 7'b0111000;
            default: a_to_g = 7'b0000001;
        endcase
    end

endmodule
