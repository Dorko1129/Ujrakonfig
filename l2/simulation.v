`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/14/2026 11:10:00 AM
// Design Name: 
// Module Name: simulation
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module simulation();

    reg [3:0] a;
    reg [3:0] b;
    reg s;
    wire [3:0] y;

    mux_module mux(.a(a), .b(b), .s(s), .y(y));

    initial begin
        a <= 4'd5;
        b <= 4'd10;
        s <= 1'd0;
    end

    always #5 s <= ~s;

endmodule
