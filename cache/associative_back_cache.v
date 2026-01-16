`timescale 1ns / 1ps



module associative_back_cache (
    input read_done,
    input read_write_cache,      
    input [9:0] address_cache,     
    input [31:0] write_data_cache, 
    input [127:0] read_data_mem,  
    input tlb_done,
    output reg [31:0] read_data_cache, 
    output reg hit_miss,       
    output reg read_write_mem,  
    output reg [9:0] write_address_mem,  
    output reg [9:0] read_address_mem,
    output reg [127:0] write_data_mem, 
    output reg cache_done
);

    reg [127:0] block[1:0][1:0];       
    reg [4:0] tag[1:0][1:0];        
    reg valid[1:0][1:0];               
    reg dirty[1:0][1:0];                
    reg lru_counter[1:0];    
    wire [1:0] word_offset = address_cache[3:2]; 
    wire [1:0] byte_offset = address_cache[1:0]; 
    wire       set_index = address_cache[4]; 
    reg [4:0] input_tag; 
   
    
    integer i, j, k, hit_index;
    initial begin
        for (j = 0; j < 2; j = j + 1) begin
            for (k = 0; k < 2; k = k + 1) begin
                valid[j][k] = 1'b0;
                dirty[j][k] = 1'b0;
                tag[j][k] = 5'b0;
                block[j][k] = 128'b0;
            end
            lru_counter[j] = 0;
        end
    end
    

    always @(*) begin
    
        cache_done = 1'b0;
        read_write_mem = 1'b0; 
        hit_miss = 1'b0;
        
        #1
       
       input_tag = address_cache[9:5];    
              
        if (tlb_done) begin
            for (j = 0; j < 2; j = j + 1) begin
                if (valid[set_index][j] && tag[set_index][j] == input_tag) begin
                    hit_miss = 1'b1;
                end
            end  
        end
                 
        if (hit_miss == 0 && tlb_done) begin
            
            if (dirty[set_index][lru_counter[set_index]]) begin
                read_write_mem = 1;
                write_address_mem = {tag[set_index][lru_counter[set_index]], set_index, 4'b0000};
                write_data_mem = block[set_index][lru_counter[set_index]];               
            end 
            
            read_address_mem = {address_cache[9:4], 4'b0000};

            #1
       
                block[set_index][lru_counter[set_index]] = read_data_mem;
                valid[set_index][lru_counter[set_index]] = 1;
                tag[set_index][lru_counter[set_index]] = input_tag;
                dirty[set_index][lru_counter[set_index]] = 0;
                hit_miss = 1;
            
        end
           
        
        if (hit_miss && read_done && tlb_done) begin
                
            for (i = 0; i < 2; i = i + 1) begin
                if (valid[set_index][i] && tag[set_index][i] == input_tag) begin
                    hit_index = i;
                end    
            end
                            
             
            if (read_write_cache) begin
                if (byte_offset == 2'b00) begin
                    block[set_index][hit_index][127 - word_offset*32 -: 32] = write_data_cache;
                end else begin
                    block[set_index][hit_index][127 - word_offset*32 - (3 - byte_offset)*8 -: 8] = write_data_cache[7:0];
                end
                dirty[set_index][hit_index] = 1;
            end else begin
                if (byte_offset == 2'b00) begin
                    read_data_cache = block[set_index][hit_index][127 - word_offset*32 -: 32];
                end else begin
                    read_data_cache = {24'b0, block[set_index][hit_index][127 - word_offset*32 - (3 - byte_offset)*8 -: 8]};
                end    
            end
      
            lru_counter[set_index] = 1 - hit_index;
            cache_done = 1;
        end
               
    end
    
endmodule

