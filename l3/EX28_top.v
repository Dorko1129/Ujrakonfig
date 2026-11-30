`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/12/2026 12:50:00 PM
// Design Name: 
// Module Name: EX28_top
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

module EX28_top(
    input wire clk,
    input wire [3:0] addr,
    output wire [7:0] spo
);

    dist_rom16 MEM(.a(addr), .spo(spo));

endmodule
