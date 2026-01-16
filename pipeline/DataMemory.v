`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/10/23 13:41:12
// Design Name: 
// Module Name: DataMemory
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


module DataMemory(
   input clk,
   input memWrite, memRead,          
   input [31:0] address, write_data, inst,
   output reg [31:0] read_data
);
   reg [31:0] memory [0:255];  
   integer i;
   
   initial begin
        for(i=0; i<256; i=i+1)begin
            memory[i] = 32'h00000000;
        end
   end

   always @(*) begin
      if (memRead) begin
            case(inst[14:12]) 
                3'b000: read_data <= {{24{memory[address >> 2][7]}}, memory[address >> 2][7:0]};
                3'b010: read_data <= memory[address >> 2];
                3'b100: read_data <= {{24'b0}, memory[address >> 2][7:0]};
                default: read_data <= 32'b0;
            endcase    
      end 
   end
    
   always @(*) begin
      if (memWrite) begin
            case(inst[14:12]) 
                3'b000: memory[address >> 2] <= {{24{write_data[31]}}, write_data[7:0]};
                3'b010: memory[address >> 2] <= write_data;
                default: memory[address >> 2] <= 32'b0;
            endcase  
      end
   end
endmodule
