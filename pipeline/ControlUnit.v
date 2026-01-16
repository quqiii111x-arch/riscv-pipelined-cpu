`timescale 1ns / 1ps

module ControlUnit(
   input [6:0] opcode,    
   output reg Branch, MemRead, MemtoReg, MemWrite, RegWrite, PCSrc,
   output reg [1:0] ALUOp, ALUSrc 
);

   always @(*) begin
      case (opcode)
         7'b0110011: begin  //add & sub & and & or & sll & srl & sra 
            ALUSrc = 0;
            MemWrite = 0;
            MemRead = 0;
            RegWrite = 1;
            Branch = 0;
            MemtoReg = 0;
            ALUOp = 2'b10;  
            PCSrc = 0; 
         end
         7'b0010011: begin  //addi & andi & slli & srli
            ALUSrc = 1;
            MemWrite = 0;
            MemRead = 0;
            RegWrite = 1;
            Branch = 0;
            MemtoReg = 0;
            ALUOp = 2'b00;
            PCSrc = 0;
         end
         7'b0000011: begin  //lw
            ALUSrc = 1;
            MemWrite = 0;
            MemRead = 1;
            RegWrite = 1;
            Branch = 0;
            MemtoReg = 1;
            ALUOp = 2'b00;
            PCSrc = 0;
         end
         7'b0100011: begin  //sw
            ALUSrc = 1;
            MemWrite = 1;
            MemRead = 0;
            RegWrite = 0;
            Branch = 0;
            MemtoReg = 1;
            ALUOp = 2'b00;
            PCSrc = 0;
         end
         7'b1100011: begin  //beq & bne &bge & blt,
            ALUSrc = 00;
            MemWrite = 0;
            MemRead = 0;
            RegWrite = 0;
            Branch = 1;
            MemtoReg = 0;
            ALUOp = 2'b01;
            PCSrc = 0;
         end
         7'b1100111: begin  // jalr
            ALUSrc = 0;
            MemWrite = 0;
            MemRead = 0;
            RegWrite = 1;
            Branch = 1;
            MemtoReg = 0;
            ALUOp = 2'b11;
            PCSrc = 1;
         end
         7'b1101111: begin  // jal
            ALUSrc = 0;
            MemWrite = 0;
            MemRead = 0;
            RegWrite = 1;
            Branch = 1;
            MemtoReg = 0;
            ALUOp = 2'b11;
            PCSrc = 0;
         end
         default: begin
            ALUSrc = 0;
            MemWrite = 0;
            MemRead = 0;
            RegWrite = 0;
            Branch = 0;
            MemtoReg = 0;
            ALUOp = 2'b11;
            PCSrc = 0;
         end
      endcase
   end
endmodule
