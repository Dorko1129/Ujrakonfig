`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/14/2026 11:06:02 AM
// Design Name: 
// Module Name: mux_sim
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


module mux_sim();
    reg [3:0] a;
    reg [3:0] b;
    reg s;
    wire [3:0] y;
    
    //module peldanyositasa
    mux_module mux(
        .a(a),
        .b(b),
        .s(s),
        .y(y)
    );
    
    //kiindulasi allapotok
    initial begin
        a <= 4'b0101;
        b <= 4'd10;
        s <= 1'd0;
    end
    
    //bekapcsolas utani armakori logika
    always #5 s <= ~s;
endmodule
