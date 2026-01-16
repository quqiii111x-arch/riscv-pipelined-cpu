`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/10/23 13:34:41
// Design Name: 
// Module Name: ImmGen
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


module ImmGen(
   input [31:0] inst,    
   output reg [31:0] imm   
);
   wire [6:0] opcode; 
   assign opcode = inst[6:0];
    
   always @(*) begin
      case (opcode)
         7'b0010011: begin  //addi & andi
            imm = {{20{inst[31]}}, inst[31:20]};      
         end
         7'b0000011: begin  //lw & lb & lbu
            imm = {{20{inst[31]}}, inst[31:20]};
         end
         7'b0100011: begin  //sw
            imm = {{20{inst[31]}}, inst[31:25], inst[11:7]};
         end
         7'b1100011: begin  //beq & bne
            imm = ({{20{inst[31]}},inst[31], inst[7], inst[30:25], inst[11:8]}) << 1;
         end
         7'b1100111: begin  // jalr
            imm = {{20{inst[31]}}, inst[31:20]};      
         end
         7'b1101111: begin  // jal
            imm = ({{12{inst[31]}}, inst[31], inst[19:12], inst[20], inst[30:21]}) << 1;      
         end
         default: begin
            imm = 0;
         end
      endcase
   end
   
endmodule