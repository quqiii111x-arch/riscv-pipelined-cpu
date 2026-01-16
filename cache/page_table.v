`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/12/10 02:19:34
// Design Name: 
// Module Name: page_table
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


// Page Table 模块：管理虚拟地址到物理地址的映射
module page_table (
//    input dirty_write_back,
//    input reference_write_back,
//    input write_back,
    input [5:0] virtual_page_tag,
    input request_page_tag,
    input tlb_hit_miss,
//    input tlb_done,
    output reg [31:0] physical_page_tag,
    //output reg dirty_fetched,
    //output reg reference_fetched,
    output page_fault,
    output reg done
);

    reg [31:0] page_table[0:63]; 
    
    integer i;
    
    initial begin
        page_table[0] = {1'b1, 29'b0, 2'd1};
        page_table[1] = {1'b1, 29'b0, 2'd3};
        page_table[2] = {1'b0, 29'b0, 2'd2};
        page_table[3] = {1'b1, 29'b0, 2'd3};
        page_table[4] = {1'b1, 29'b0, 2'd2};
        page_table[5] = 32'b0;
        page_table[6] = 32'b0;
        page_table[7] = {1'b1, 29'b0, 2'd1}; 
        page_table[8] = {1'b1, 29'b0, 2'd1};
        page_table[9] = 32'b0;
        page_table[10] = {1'b1, 29'b0, 2'd1}; 
        for (i = 11; i < 32; i = i +1) begin
            page_table[i] = 32'b0;
        end
   
    end
    
    assign page_fault = (page_table[virtual_page_tag][31] == 1'b0);


    always @(*) begin
 
        done = 0;
        if(request_page_tag && page_fault == 0) begin
             physical_page_tag = {30'b0, page_table[virtual_page_tag][1:0]};
             done = 1;
        end 
        
       
        if(tlb_hit_miss) done = 0;
       
        
    end
    
    


endmodule

