`timescale 1ns / 1ps

module ID_EX(
    input clk,
    input lu_hazard_detected,
    input [31:0] pc_in, inst_in,
    input [31:0] read_data1_in, read_data2_in, imm_in,
    input RegWrite_in, MemRead_in, MemWrite_in, MemtoReg_in, Branch_in, PCSrc_in,
    input [1:0] ALUOp_in, ALUSrc_in, 
    output reg [31:0] pc_out, inst_out,
    output reg [31:0] read_data1_out, read_data2_out, imm_out,
    output reg RegWrite_out, MemRead_out, MemWrite_out, MemtoReg_out, Branch_out, PCSrc_out,
    output reg [1:0] ALUOp_out, ALUSrc_out
);

    initial begin
        pc_out = 32'b0;
        read_data1_out = 32'b0;
        read_data2_out = 32'b0;
        imm_out = 32'b0;
        ALUSrc_out = 2'b00;
        RegWrite_out = 1'b0;
        MemRead_out = 1'b0;
        MemWrite_out = 1'b0;
        MemtoReg_out = 1'b0;
        Branch_out = 1'b0;
        ALUOp_out = 2'b0;
        inst_out = 32'b0;
        PCSrc_out = 1'b0;
    end
    
    always @(posedge clk) begin
        if(lu_hazard_detected == 0) begin    
            pc_out <= pc_in;
            inst_out <= inst_in;
            read_data1_out <= read_data1_in;
            read_data2_out <= read_data2_in;
            imm_out <= imm_in;
            ALUSrc_out <= ALUSrc_in;
            RegWrite_out <= RegWrite_in;
            MemRead_out <= MemRead_in;
            MemWrite_out <= MemWrite_in;
            MemtoReg_out <= MemtoReg_in;
            Branch_out <= Branch_in;
            ALUOp_out <= ALUOp_in;
            PCSrc_out <= PCSrc_in;
        end 
        else begin
            pc_out <= pc_in;
            inst_out <= inst_in;
            read_data1_out <= read_data1_in;
            read_data2_out <= read_data2_in;
            imm_out <= imm_in;
            ALUSrc_out <= 0;
            RegWrite_out <= 0;
            MemRead_out <= 0;
            MemWrite_out <= 0;
            MemtoReg_out <= 0;
            Branch_out <= 0;
            ALUOp_out <= 0;
            PCSrc_out <= 0;
        end
    end
    
endmodule