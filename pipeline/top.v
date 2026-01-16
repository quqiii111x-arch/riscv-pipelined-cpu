`timescale 1ns / 1ps

module top(
    input clk,
    input reset,                                        
    output [31:0] alu_result,
    output [31:0] reg0, reg1, reg2, reg3, mem0, mem1,             
    output [31:0] test
);

    wire [31:0] inst, read_data1, read_data2, imm, alu_in, alu_out, adder1_out, adder2_out, write_data, data_mem_out, next_pc, adder2_in;
    reg [31:0] pc;
    wire [3:0] alu_control_out;
    wire [1:0] alu_op;
    wire reg_write, branch, mem_read, mem_write, mem_to_reg, zero_flag, pc_src, alu_src;
    
    wire [31:0] IF_ID_pc, IF_ID_inst;
    wire [31:0] ID_EX_pc, ID_EX_read_data1, ID_EX_read_data2, ID_EX_imm, ID_EX_inst;
    wire [1:0] ID_EX_ALUOp;
    wire ID_EX_RegWrite, ID_EX_MemRead, ID_EX_MemWrite, ID_EX_MemtoReg, ID_EX_Branch, ID_EX_PCSrc, ID_EX_ALUSrc;
    wire [31:0] EX_MEM_alu_out, EX_MEM_write_data, EX_MEM_addSum, EX_MEM_inst;
    wire EX_MEM_RegWrite, EX_MEM_MemRead, EX_MEM_MemWrite, EX_MEM_MemtoReg, EX_MEM_zero, EX_MEM_Branch;
    wire [31:0] MEM_WB_alu_out, MEM_WB_mem_data, MEM_WB_inst;
    wire MEM_WB_RegWrite, MEM_WB_MemtoReg;
    
    wire IF_Flush, lu_hazard_detected, sel_next;
    wire [1:0] forwardA, forwardB;
    wire [2:0] compare;
    wire [31:0] EX_aluInA, EX_aluInB;
    wire [31:0] pc_tem;
    wire ID_branch;
    
    wire [31:0] muxB_input10, hdu_in1, hdu_in2;
    
    initial begin
        pc <= 0;
    end
    
    
     always @(posedge clk or posedge reset) begin
        if (reset)
            pc <= 0;                
        else
            pc <= next_pc;      
    end
    
    
    assign reg0 = ID_EX_Branch & zero_flag;//ID_EX_ALUSrc;//reg_file.registers[0];
    assign reg1 = alu_control_out;//reg_file.registers[1];
    assign reg2 = alu_in;
    assign reg3 = ID_EX_read_data1;
    assign mem0 = alu_result;
    assign mem1 = EX_MEM_alu_out;//data_mem.memory[1];
    assign test = EX_MEM_inst;//ID_EX_imm;   

    
    InstructionMemory inst_mem (
        .address(pc),
        .inst(inst)
    );
    
    IF_ID if_id (
        .clk(clk),
        .IF_Flush(IF_Flush),
        .IF_ID_Write(!lu_hazard_detected),
        .pc_in(pc),
        .inst_in(inst),
        .pc_out(IF_ID_pc),
        .inst_out(IF_ID_inst)
    );


    RegisterFile reg_file (
        .clk(clk),
        .regWrite(MEM_WB_RegWrite),
        .read_reg1(IF_ID_inst[19:15]),
        .read_reg2(IF_ID_inst[24:20]),
        .write_reg(MEM_WB_inst[11:7]),
        .write_data(write_data),
        .read_data1(read_data1),
        .read_data2(read_data2)
    );

    ImmGen imm_gen (
        .inst(IF_ID_inst),
        .imm(imm)
    );
    
    compareGen com_gen(
        .inst(IF_ID_inst),
        .compare(compare)
    );
    
    ControlUnit control_unit (
        .opcode(IF_ID_inst[6:0]),
        .Branch(branch),
        .MemRead(mem_read),
        .MemtoReg(mem_to_reg),
        .MemWrite(mem_write),
        .ALUSrc(alu_src),
        .RegWrite(reg_write),
        .ALUOp(alu_op),
        .PCSrc(pc_src)
    );
    
//    Mux cmpMux1(
//        .input0(IF_ID_pc),
//        .input1(read_data1),
//        .sel(IF),
//        .out(adder2_in)
//    );
    
    Mux hduIn1(
        .input0(read_data1),
        .input1(EX_MEM_alu_out),
        .sel(ID_branch && lu_hazard_detected),
        .out(hdu_in1)
    );
    
    Mux hduIn2(
        .input0(read_data2),
        .input1(EX_MEM_alu_out),
        .sel(ID_branch && lu_hazard_detected),
        .out(hdu_in2)
    );
    
    hazardDetectUnit hdu(
        .ID_rd(ID_EX_inst[11:7]),
        .IF_rs1(IF_ID_inst[19:15]),
        .IF_rs2(IF_ID_inst[24:20]),
        .EX_rd(EX_MEM_inst[11:7]),
        .ID_memRead(ID_EX_MemRead),
        .IF_memWrite(mem_write),
        .EX_memRead(EX_MEM_MemRead),
        .ID_regWrite(ID_EX_RegWrite),
        .compare(compare),
        .read_reg1(hdu_in1),
        .read_reg2(hdu_in2),
        .lu_hazard_detected(lu_hazard_detected),
        .IF_Flush(IF_Flush)
    );
    
    assign ID_branch = (IF_ID_inst[6:0] == 7'b1100011);
    
    Mux mux1(
        .input0(IF_ID_pc),
        .input1(read_data1),
        .sel(pc_src),
        .out(adder2_in)
    );
    
    Adder adder2 (
        .A(adder2_in),
        .B(imm),
        .Sum(adder2_out)
    );
    
    ID_EX id_ex (
        .clk(clk),
        .lu_hazard_detected(lu_hazard_detected),
        .pc_in(IF_ID_pc),
        .read_data1_in(read_data1),
        .read_data2_in(read_data2),
        .imm_in(imm),
        .inst_in(IF_ID_inst),
        //.rd_in(IF_ID_inst[11:7]),
        //.alu_control_in({IF_ID_inst[30], IF_ID_inst[14:12]}),
        .ALUOp_in(alu_op),
        .ALUSrc_in(alu_src),
        .RegWrite_in(reg_write),
        .MemRead_in(mem_read),
        .MemWrite_in(mem_write),
        .MemtoReg_in(mem_to_reg),
        .Branch_in(branch),
        .PCSrc_in(pc_src),
        .pc_out(ID_EX_pc),
        .read_data1_out(ID_EX_read_data1),
        .read_data2_out(ID_EX_read_data2),
        .imm_out(ID_EX_imm),
        .inst_out(ID_EX_inst),
        //.rd_out(ID_EX_rd),
        //.alu_control_out(ID_EX_alu_control),
        .ALUOp_out(ID_EX_ALUOp),
        .ALUSrc_out(ID_EX_ALUSrc),
        .RegWrite_out(ID_EX_RegWrite),
        .MemRead_out(ID_EX_MemRead),
        .MemWrite_out(ID_EX_MemWrite),
        .MemtoReg_out(ID_EX_MemtoReg),
        .Branch_out(ID_EX_Branch),
        .PCSrc_out(ID_EX_PCSrc)
    );
    
    ALUControl alu_control (
        .ALUOp(ID_EX_ALUOp),
        .inst({ID_EX_inst[30], ID_EX_inst[14:12]}),
        .ALUControl(alu_control_out)
    );    
    
    Mux_3to1 mux3to1A(
        .input00(ID_EX_read_data1),
        .input01(write_data),
        .input10(EX_MEM_alu_out),
        .sel(forwardA),
        .out(EX_aluInA)
    );
    
    Mux muxB10(
        .input0(EX_MEM_alu_out), 
        .input1(data_mem_out),
        .sel(ID_EX_inst[6:0] == 7'b0100011 && EX_MEM_MemRead),
        .out(muxB_input10)
    );
    
    Mux_3to1 mux3to1B(
        .input00(ID_EX_read_data2),
        .input01(write_data),
        .input10(muxB_input10),
        .sel(forwardB),
        .out(EX_aluInB)
    );
    
    Mux mux_alua(
        .input0(EX_aluInB), 
        .input1(ID_EX_imm),
        .sel(ID_EX_ALUSrc),
        .out(alu_in)
    );
    
    ALU alu (
        .A(EX_aluInA),
        .B(alu_in),
        .pc(ID_EX_pc),
        .ALUControl(alu_control_out),
        .ALU_result(alu_result),
        .zero(zero_flag)
    );
    
    
    
    forwardUnit foru(
        .ID_rs1(ID_EX_inst[19:15]),
        .ID_rs2(ID_EX_inst[24:20]),
        .EX_rd(EX_MEM_inst[11:7]),
        .EX_regWrite(EX_MEM_RegWrite),
        .MEM_rd(MEM_WB_inst[11:7]),
        .MEM_regWrite(MEM_WB_RegWrite),
        .forwardA(forwardA),
        .forwardB(forwardB)
        );
    
    EX_MEM ex_mem (
        .clk(clk),
        .alu_out_in(alu_result),
        .write_data_in(EX_aluInB),
        .inst_in(ID_EX_inst),
        .RegWrite_in(ID_EX_RegWrite),
        .MemRead_in(ID_EX_MemRead),
        .MemWrite_in(ID_EX_MemWrite),
        .MemtoReg_in(ID_EX_MemtoReg),
        .addSum_in(adder2_out),
        .zero_in(zero_flag),
        .Branch_in(ID_EX_Branch),
        .alu_out_out(EX_MEM_alu_out),
        .write_data_out(EX_MEM_write_data),
        .inst_out(EX_MEM_inst),
        .RegWrite_out(EX_MEM_RegWrite),
        .MemRead_out(EX_MEM_MemRead),
        .MemWrite_out(EX_MEM_MemWrite),
        .MemtoReg_out(EX_MEM_MemtoReg),
        .addSum_out(EX_MEM_addSum),
        .zero_out(EX_MEM_zero),
        .Branch_out(EX_MEM_Branch)
    );

    DataMemory data_mem (
        .clk(clk),
        .memWrite(EX_MEM_MemWrite),
        .memRead(EX_MEM_MemRead),
        .address(EX_MEM_alu_out),
        .write_data(EX_MEM_write_data),
        .read_data(data_mem_out),
        .inst(EX_MEM_inst)
    );
    
    MEM_WB mem_wb (
        .clk(clk),
        .alu_out_in(EX_MEM_alu_out),
        .mem_data_in(data_mem_out),
        .inst_in(EX_MEM_inst),
        .RegWrite_in(EX_MEM_RegWrite),
        .MemtoReg_in(EX_MEM_MemtoReg),
        .alu_out_out(MEM_WB_alu_out),
        .mem_data_out(MEM_WB_mem_data),
        .inst_out(MEM_WB_inst),
        .RegWrite_out(MEM_WB_RegWrite),
        .MemtoReg_out(MEM_WB_MemtoReg)
    );

    Mux mux2 (
        .input0(MEM_WB_alu_out),
        .input1(MEM_WB_mem_data),
        .sel(MEM_WB_MemtoReg),
        .out(write_data)
    );

    Adder adder1 (
        .A(pc),
        .B(4),
        .Sum(adder1_out)
    );

    Mux mux3 (
        .input0(adder1_out),
        .input1(adder2_out),
        .sel((IF_Flush && (compare != 3'b111))),
        .out(pc_tem)
    );
       
    Mux muxPC (
        .input0(pc_tem),
        .input1(pc),
        .sel(lu_hazard_detected),
        .out(next_pc)
    );
    
endmodule
