`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/14/2026 01:20:02 PM
// Design Name: 
// Module Name: clkdiv_sim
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


module clkdiv_sim();

//változók
reg clk;
reg clr;
wire clk190;
wire clk25m;
wire clk3;
reg q[24:0];

//peldanyositas
module clkdiv div(
    .clk(clk),
    .clr(clr),
    .clk190(clk190),
    .clk25m(clk25m),
    .clk3(clk3)
)


//kezdeti ertekinicializalas

initial begin

clr = 0;

endmodule
