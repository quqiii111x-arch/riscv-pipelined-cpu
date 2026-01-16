`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/11 13:29:45
// Design Name: 
// Module Name: MUX_3to1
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


module Mux_3to1(
   input [31:0] input00, input01, input10,
   input [1:0] sel,
   output [31:0] out
);
   assign out = (sel == 2'b00) ? input00 :
                (sel == 2'b01) ? input01 :
                (sel == 2'b10) ? input10 :
                32'b0; 

endmodule
