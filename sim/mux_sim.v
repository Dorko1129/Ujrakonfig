`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/14/2026 12:49:06 PM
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

//minden bemenethez dekklarálunk egy regisztert
//minden kimenethez szintén deklarálunk
//azonos typusú változókat (wire, reg)

reg [3:0] a;
reg [3:0] b;
reg s;
wire [3:0] y;

//példányosítása a mux-nak

module_mux mux(
    .a(a),
    .b(b),
    .s(s),
    .y(y)
    );
    
//kiindulo allapot ertekeinek beallitasa

initial begin
    a <= 4'd5;
    b <= 4'd10;
    s <= 1'd0;
end

//aramkori logika 
always #5 s <= ~s;

endmodule
