`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/12/10 02:18:08
// Design Name: 
// Module Name: translation_look_aside_buffer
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


module translation_look_aside_buffer (
    input [13:0] virtual_address,
//    input input_read_write,
    input [31:0] physical_page_tag,
//    input dirty_fetched,
//    input reference_fetched,
    input page_fault,
    input done,
    output reg [9:0] physical_address,
//    output reg output_read_write,
//    output reg dirty_write_back,
//    output reg reference_write_back,
//    output reg write_back,
    output reg [5:0] virtual_page_tag,
    output reg request_page_tag,
    output reg hit_miss,
    output reg tlb_done
);


    reg [1:0] tlb[3:0]; 
    reg [5:0] tag[3:0];
    reg valid[3:0];
    reg [1:0] lru_counter[3:0]; 
//    reg hit_miss;
    reg dirty[3:0];
    
    wire [5:0] vpn = virtual_address[13:8]; 
    wire [1:0] ppn = physical_page_tag[1:0];
    wire [7:0] page_offset = virtual_address[7:0];



    

    integer i, j, k, p, hit_index;
    
    
           

    initial begin
        hit_miss = 0;
        request_page_tag = 0;
//        tlb_done = 0;
        
        for (i = 0; i < 4; i = i + 1) begin
            tlb[i] = 2'b0;
            tag[i] = 6'b0;
            valid[i] = 1'b0;
            dirty[i] = 1'b0;
        end
        
        lru_counter[0] = 2'b00;
        lru_counter[1] = 2'b01;
        lru_counter[2] = 2'b10;
        lru_counter[3] = 2'b11;
        
    end
    
                
    always @(*) begin
        tlb_done = 0;
        hit_miss = 1'b0;
        
        for (j = 0; j < 4; j = j + 1) begin
            if (valid[j] && vpn == tag[j]) begin
                hit_miss = 1'b1;
                hit_index = j;
                physical_address = {tlb[j], page_offset};    
            end
        end   
        
        
    
        if (hit_miss == 0) begin
            for (p = 0; p < 4; p = p + 1) begin
                if (lru_counter[p] == 2'b00) hit_index = p;
            end
          
            request_page_tag = 1;
            virtual_page_tag = virtual_address[13:8];  
           
            
            if (done) begin
                tlb[hit_index] = ppn;
                valid[hit_index] = 1'b1;
                tag[hit_index] = vpn;
                physical_address = {ppn, page_offset}; 
                hit_miss = 1;
            end       
            

            
        end
        
      
        if  (hit_miss) begin
        
            if (lru_counter[hit_index] != 2'b11) begin
                for (k = 0; k < 4; k = k + 1) begin
                    if (lru_counter[k] > lru_counter[hit_index]) lru_counter[k] = lru_counter[k] - 1;
                end
                 lru_counter[hit_index] = 2'b11;
            end 
          
            tlb_done = 1;
            
        end
        
        
    end
    
endmodule