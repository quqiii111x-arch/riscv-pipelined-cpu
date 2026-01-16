`timescale 1ns / 1ps

module hazardDetectUnit(
    input [4:0] ID_rd, IF_rs1, IF_rs2, EX_rd,
    input ID_memRead, IF_memWrite, EX_memRead, ID_regWrite,
    input [2:0] compare, 
    input [31:0] read_reg1, read_reg2, 
    output reg lu_hazard_detected, IF_Flush
    );
    
    initial begin
        IF_Flush = 0;
        lu_hazard_detected = 0;
    end
    
    wire [31:0] reg_diff;
    assign reg_diff = read_reg1 - read_reg2;
    
    always@(*) begin
        if(ID_memRead == 1 && IF_memWrite == 0 && ((IF_rs2 == ID_rd) || (IF_rs1 == ID_rd))) begin
            lu_hazard_detected <= 1;
        end else if(compare != 3'b111 && EX_memRead == 1 && ((IF_rs2 == EX_rd) || (IF_rs1 == EX_rd))) begin
            lu_hazard_detected <= 1;
        end else if(compare != 3'b111 && ((IF_rs2 == ID_rd) || (IF_rs1 == ID_rd)) && ID_regWrite) begin
            lu_hazard_detected <= 1;
        end else begin
            lu_hazard_detected <= 0;
        end
        if(compare == 3'b000 && reg_diff == 0) begin
            IF_Flush <= 1;
        end else if(compare == 3'b001 && reg_diff != 0) begin
            IF_Flush <= 1;
        end else if(compare == 3'b010 && reg_diff[31] == 0) begin // read_reg1 > read_reg2
            IF_Flush <= 1;
        end else if(compare == 3'b011 && reg_diff[31] == 1) begin // read_reg1 < read_reg2
            IF_Flush <= 1;
        end else if(compare == 3'b100) begin
            IF_Flush <= 1;
        end else begin
            IF_Flush <= 0;
        end    
    end
    
endmodule
