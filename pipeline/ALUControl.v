`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/10/23 13:38:34
// Design Name: 
// Module Name: ALUControl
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


module ALUControl(
   input [1:0] ALUOp,    
   input [3:0] inst,    
   output reg [3:0] ALUControl
);
   always @(*) begin
      case (ALUOp)
         2'b00: begin 
            case(inst[2:0])
                3'b000:ALUControl = 4'b0010; //addi & lb
                3'b111:ALUControl = 4'b0000; //andi
                3'b001:ALUControl = 4'b0011; //slli
                3'b101:ALUControl = 4'b0100; //srli
                3'b010:ALUControl = 4'b0010; //lw & sw
                3'b100:ALUControl = 4'b0010; //lbu
                default: ALUControl = 4'b1111;
            endcase         
         end
         2'b01: begin
            case(inst[2:0])
                3'b000:ALUControl = 4'b0110; //beq
                3'b001:ALUControl = 4'b0111; //bne
                3'b100:ALUControl = 4'b1000; //blt
                3'b101:ALUControl = 4'b1001; //bge
                default: ALUControl = 4'b1111; 
            endcase
         end 
         2'b10: begin
            case (inst)
               4'b0000: ALUControl = 4'b0010;  //add
               4'b1000: ALUControl = 4'b0110;  //sub
               4'b0001: ALUControl = 4'b0011;  //sll 
               4'b0101: ALUControl = 4'b0100;  //srl
               4'b1101: ALUControl = 4'b0101;  //sra   
               4'b0111: ALUControl = 4'b0000;  //and
               4'b0110: ALUControl = 4'b0001;  //or
               default: ALUControl = 4'b1111;
            endcase
         end
         2'b11: ALUControl = 4'b1011; //jal & jalr
      endcase
   end
   
endmodule