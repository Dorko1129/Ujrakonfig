`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/14/2026 11:00:06 AM
// Design Name: 
// Module Name: mux_module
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


module mux_module #(parameter N=4) (
    input wire [N-1:0] a,
    input wire [N-1:0] b,
    input wire s,
    output wire [N-1:0] y);
    
    assign y = (s==0) ? a : b;
endmodule
