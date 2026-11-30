`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/14/2026 11:40:00 AM
// Design Name: 
// Module Name: clkdiv_top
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

module clkdiv_top(
    input wire CLK100MHZ,
    input wire BTNC,
    output wire LED
);

    clkdiv U1 (
        .clk(CLK100MHZ),
        .clr(BTNC),
        .clk190(),
        .clk25m(),
        .clk3(LED)
    );

endmodule
