`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/10 21:13:21
// Design Name: 
// Module Name: EX_MEM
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


module EX_MEM(
    input clk,
    input [31:0] alu_out_in, write_data_in, addSum_in, inst_in,
    input RegWrite_in, MemRead_in, MemWrite_in, MemtoReg_in, zero_in, Branch_in,
    output reg [31:0] alu_out_out, write_data_out, inst_out,
    output reg RegWrite_out, MemRead_out, MemWrite_out, MemtoReg_out, zero_out, Branch_out,
    output reg [31:0] addSum_out
);

     initial begin
        alu_out_out = 32'b0;
        write_data_out = 32'b0;
        addSum_out = 32'b0;
        inst_out = 32'b0;
        RegWrite_out = 1'b0;
        MemRead_out = 1'b0;
        MemWrite_out = 1'b0;
        MemtoReg_out = 1'b0;
        zero_out = 1'b0;
        Branch_out = 1'b0;
    end

    always @(posedge clk) begin
        alu_out_out <= alu_out_in;
        write_data_out <= write_data_in;
        inst_out <= inst_in;
        RegWrite_out <= RegWrite_in;
        MemRead_out <= MemRead_in;
        MemWrite_out <= MemWrite_in;
        MemtoReg_out <= MemtoReg_in;
        addSum_out <= addSum_in;
        zero_out <= zero_in;
        Branch_out <= Branch_in;
    end
endmodule
