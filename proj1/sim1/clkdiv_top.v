`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/14/2026 11:30:25 AM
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


module clkdiv_top();
      reg clk;
      reg clr;
      wire clk150;
      wire clk25m;
      wire clk3;
      reg [24:0] q;
      clkdiv_top clkdiv (
      .q(q)
      );
endmodule
