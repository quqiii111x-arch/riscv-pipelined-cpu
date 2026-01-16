`timescale 1ns / 1ps

module forwardUnit(
    input [4:0] ID_rs1,
    input [4:0] ID_rs2,
    input [4:0] EX_rd,
    input EX_regWrite,
    input [4:0] MEM_rd,
    input MEM_regWrite,
    output reg [1:0] forwardA,
    output reg [1:0] forwardB
    );
    
    wire ex1, ex2, mem1, mem2;
    
    assign ex1 = (EX_regWrite == 1 && EX_rd != 0) && (EX_rd == ID_rs1);
    assign ex2 = (EX_regWrite == 1 && EX_rd != 0) && (EX_rd == ID_rs2);
    assign mem1 = (MEM_regWrite == 1 && MEM_rd != 0) && (MEM_rd == ID_rs1);
    assign mem2 = (MEM_regWrite == 1 && MEM_rd != 0) && (MEM_rd == ID_rs2);
    
    initial begin
        forwardA = 2'b00;
        forwardB = 2'b00;
    end

    always@(*) begin
        forwardA = 2'b00;
        forwardB = 2'b00;
        if (ex1) forwardA = 2'b10;
        if (ex2) forwardB = 2'b10;
        if (mem1 && !ex1) forwardA = 2'b01;
        if (mem2 && !ex2) forwardB = 2'b01;
//        if(ex1 == 1) forwardA = 2'b10;
//        if(ex2 == 1) forwardB = 2'b10;
//        if(mem1 == 1 && ex1 == 0) forwardA = 2'b01;
//        if(mem2 == 1 && ex2 == 0) forwardB = 2'b01;
//        if(ex1 == 0 && mem1 == 0) forwardA = 2'b00;
//        if(ex2 == 0 && mem2 == 0) forwardB = 2'b00;
    end

endmodule
