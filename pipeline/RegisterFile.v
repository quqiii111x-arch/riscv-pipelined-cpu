`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/10/23 12:46:15
// Design Name: 
// Module Name: RegisterFile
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


module RegisterFile(
   input clk,
   input regWrite,              
   input [4:0] read_reg1, read_reg2, write_reg,  
   input [31:0] write_data, 
   output [31:0] read_data1, read_data2  
);
   reg [31:0] registers [31:0];
   integer i;

   initial begin
        for(i=0; i<32; i=i+1)begin
            registers[i] = 32'h00000000;
        end
        //registers[5] = 32'h00000001;
   end

   assign read_data1 = registers[read_reg1];
   assign read_data2 = registers[read_reg2];

   always @(*) begin
      if (regWrite && write_reg!= 0) registers[write_reg] <= write_data;
   end
endmodule