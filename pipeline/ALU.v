`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/10/23 13:34:00
// Design Name: 
// Module Name: ALU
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


module ALU(
   input [31:0] A, B, pc,      
   input [3:0] ALUControl, 
   output reg [31:0] ALU_result,
   output reg zero
   );
   always @(*) begin
      case (ALUControl)
         4'b0000: ALU_result = A & B;  
         4'b0001: ALU_result = A | B;  
         4'b0010: ALU_result = A + B;
         4'b0011: ALU_result = A << B;
         4'b0100: ALU_result = A >> B;
         4'b0101: ALU_result = $signed(A) >>> B;
         4'b0110: begin
            ALU_result = A - B;
            zero = (ALU_result == 0) ? 1: 0;
         end   
         4'b0111: begin
            ALU_result = A - B;  
            zero = (ALU_result != 0) ? 1: 0;
         end   
         4'b1000: begin
            ALU_result = A - B;
            zero = (ALU_result[31] == 1) ? 1: 0;
         end   
         4'b1001: begin
            ALU_result = A - B;  
            zero = (ALU_result[31] == 0) ? 1: 0;
         end
         4'b1011: begin
            ALU_result = pc + 4;
            zero = 1;
         end   
         default: ALU_result = 32'b0;
      endcase
   end
   
   
  
   
endmodule
