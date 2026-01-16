`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/10 21:13:36
// Design Name: 
// Module Name: MEM_WB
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


module MEM_WB(
    input clk,
    input [31:0] alu_out_in, mem_data_in, inst_in,
    input RegWrite_in, MemtoReg_in,
    output reg [31:0] alu_out_out, mem_data_out, inst_out,
    output reg RegWrite_out, MemtoReg_out
);

    initial begin
        alu_out_out = 32'b0;
        mem_data_out = 32'b0;
        inst_out = 32'b0;
        RegWrite_out = 1'b0;
        MemtoReg_out = 1'b0;
    end

    always @(posedge clk) begin
        alu_out_out <= alu_out_in;
        mem_data_out <= mem_data_in;
        inst_out <= inst_in;
        RegWrite_out <= RegWrite_in;
        MemtoReg_out <= MemtoReg_in;
    end
endmodule
