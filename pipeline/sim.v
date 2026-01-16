`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/10/26 21:22:45
// Design Name: 
// Module Name: sim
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


module sim();
    reg clk;
    reg reset;
    wire [31:0] alu_result;
    wire [31:0] reg0, reg1, reg2, reg3, mem0, mem1;
    wire [31:0] test; 
    
    // 实例化顶层模块
    top uut (
        .clk(clk),
        .reset(reset),
        .alu_result(alu_result),
        .reg0(reg0),
        .reg1(reg1),
        .reg2(reg2),
        .reg3(reg3),
        .mem0(mem0),
        .mem1(mem1),
        .test(test)
    );

    // 时钟信号生成
    initial begin
        reset = 0;
        clk = 0;
    end
         
        
initial begin
        while ($time < 60) @(posedge clk)begin
            $display("===============================================");
            $display("Clock cycle %d, PC = %H", $time/2, uut.pc);
            $display("ra = %H, t0 = %H, t1 = %H", uut.reg_file.registers[1], uut.reg_file.registers[5], uut.reg_file.registers[6]);
            $display("t2 = %H, t3 = %H, t4 = %H", uut.reg_file.registers[7], uut.reg_file.registers[28], uut.reg_file.registers[29]);
            $display("===============================================");
//            $display("IF_ID_pc:%H",uut.IF_ID_pc >> 2);
//            $display("ID_EX_pc:%H",uut.ID_EX_pc >> 2);
//            $display("alu_in:%H",uut.alu_in);
//            $display("pc_Src:%H",uut.pc_src);
//            $display("adder2_out:%H",uut.adder2_out);
//            $display("lu_hazard_detected:%H",uut.lu_hazard_detected);
//            $display("adder2_in:%H",uut.adder2_in);
//            $display("imm:%H",uut.imm);
//            $display("branch:%H",uut.IF_Flush && uut.compare != 3'b111);
//            $display("compare:%H",uut.compare);
//            $display("data_meme[0]:%H",uut.data_mem.memory[0]);
//            $display("data_meme[1]:%H",uut.data_mem.memory[1]);
        end
        $finish();
    end
    always #1 clk = ~clk;
    


endmodule


