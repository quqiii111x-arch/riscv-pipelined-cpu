`timescale 1ns / 1ps

module IF_ID(
    input clk,
    input IF_Flush,
    input IF_ID_Write,
    input [31:0] pc_in,
    input [31:0] inst_in,
    output reg [31:0] pc_out,
    output reg [31:0] inst_out
);

    initial begin
        pc_out = 32'b0;
        inst_out = 32'b0;
    end
    
    always @(posedge clk) begin
        if (IF_Flush) begin
            inst_out <= 32'b0;
            pc_out <= 32'b0;
        end else if (IF_ID_Write) begin
            inst_out <= inst_in;
            pc_out <= pc_in;
        end 
    end
endmodule