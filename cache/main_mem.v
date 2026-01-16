`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/12/10 02:19:04
// Design Name: 
// Module Name: main_mem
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



module main_mem (
    input read_write_mem,
    input [9:0] write_address_mem,
    input [9:0] read_address_mem,
    input [127:0] write_data_mem,
    input cache_hit,
    output reg [127:0] read_data_mem,
    output reg read_done
//    output reg write_done
);

    reg [31:0] memory [255:0]; 
    integer i;
    
    wire [7:0] read_addr = read_address_mem[9:2];
    wire [7:0] write_addr = write_address_mem[9:2];
    
   

    //assign read_data_mem = {memory[read_addr], memory[read_addr+1], memory[read_addr+2], memory[read_addr+3]};

    initial begin
        read_done = 0;
          
        for (i = 0; i < 256; i = i + 1) begin
            memory[i] = 32'h0;
        end
        
        
        memory[0] = 32'hA;
        memory[1] = 32'hE;
        memory[2] = 32'hF;
        memory[3] = 32'h55555555;

        memory[16] = 32'hBBBBBBBB;
        memory[17] = 32'hAAAAAAAA;
        memory[18] = 32'hEEEEEEEE;
        memory[19] = 32'hCCCCCCCC;

        memory[64] = 32'h11111111;
        memory[65] = 32'h22222222;
        memory[66] = 32'h33333333;
        memory[67] = 32'h44444444;

        memory[80] = 32'h281;
        memory[81] = 32'h285;
        memory[82] = 32'h0;
        memory[83] = 32'h28d;

        memory[84] = 32'h281;
        memory[85] = 32'h285;
        memory[86] = 32'h0;
        memory[87] = 32'h28d;

        memory[100] = 32'h191;
        memory[101] = 32'h195;
        memory[102] = 32'h199;
        memory[103] = 32'h191;

        memory[116] = 32'h1d1;
        memory[117] = 32'h1d5;
        memory[118] = 32'h1d9;
        memory[119] = 32'h1dd;

        memory[132] = 32'h55555555;
        memory[133] = 32'h66666666;
        memory[134] = 32'h77777777;
        memory[135] = 32'h88888888;

        memory[160] = 32'h281;
        memory[161] = 32'h0;
        memory[162] = 32'h285;
        memory[163] = 32'h28d;

        memory[192] = 32'h55555555;
        memory[193] = 32'h66666666;
        memory[194] = 32'h77777777;
        memory[195] = 32'h88888888;

        memory[196] = 32'h55555555;
        memory[197] = 32'h66666666;
        memory[198] = 32'h77777777;
        memory[199] = 32'h88888888;

        memory[228] = 32'h391;
        memory[229] = 32'h0;
        memory[230] = 32'h395;
        memory[231] = 32'h39d;

        memory[244] = 32'h3d1;
        memory[245] = 32'h3d5;
        memory[246] = 32'h3d9;
        memory[247] = 32'h3dd;
       

    end

    always @(*) begin
            
            $display("write_data_mem %h",write_data_mem);
            $display("write_data_mem[127:96] %h",write_data_mem[127:96]);
            $display("write_data_mem[127:96] %h",write_data_mem[95:64]);
            $display("write_data_mem[127:96] %h",write_data_mem[63:32]);
            $display("write_data_mem[127:96] %h",write_data_mem[31:0]);

        read_done = 0;
        if (read_write_mem) begin
            memory[write_addr] = write_data_mem[127:96];
            memory[write_addr+1] = write_data_mem[95:64];
            memory[write_addr+2] = write_data_mem[63:32];
            memory[write_addr+3] = write_data_mem[31:0];
        end 
        read_data_mem = {memory[read_addr], memory[read_addr+1], memory[read_addr+2], memory[read_addr+3]};
        read_done = 1;
        
          $display("mem0 %h", memory[100]);
          $display("mem1 %h", memory[101]);
          $display("mem2 %h",memory[102]);
          $display("mem3 %h",memory[103]);
        
        if (cache_hit) read_done = 0;

    end
endmodule

