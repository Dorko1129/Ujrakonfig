`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/14/2026 01:12:37 PM
// Design Name: 
// Module Name: clkdiv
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


module clkdiv(
input wire clk,
input wire clr,
output wire clkl90,
output wire clk25m,
output wire clk3
);

//szamlalo
reg [24:0] q;

//aramkori logika
always @(posedge clk or posedge clr)
begin
    if (clr == 1) //reset gomb
        q <= 0;
    else 
        q <= q+1; //minden ciklust számol
end

//kimenetek hozzarendelése a szamlalo helyes értékeihez

assign clk190 = q[19];
assign clk25m = q[1];
assign clk3 = q[24];

endmodule
