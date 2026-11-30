`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/14/2026 12:34:23 PM
// Design Name: 
// Module Name: module_mux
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


module module_mux # (parameter N=4)(
    input wire [N-1:0] a,
    input wire [N-1:0] b,
    input wire s,
    output wire [N-1:0] y);
    //aramkori logika
    assign y = (s==0)? a:b;
endmodule
    


