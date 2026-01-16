`timescale 1ns / 1ps

module compareGen (
    input [31:0] inst,       // 4-bit instruction input
    output reg [2:0] compare   // 2-bit comparison signal output
);

    // Define instruction opcodes
    parameter BEQ = 3'b000;
    parameter BNE = 3'b001;
    parameter BGT = 3'b100;
    parameter BLT = 3'b101;
    
    initial begin
        compare = 3'b111;
    end

    always @(*) begin
        if(inst[6:0] == 7'b1100011) begin
            case (inst[14:12])
                BEQ: compare = 3'b000;  // beq
                BNE: compare = 3'b001;  // bne
                BGT: compare = 3'b010;  // bgt
                BLT: compare = 3'b011;  // blt
                default: compare = 3'b111; // Default case
            endcase
         end else if (inst[6:0] == 7'b1100111 || inst[6:0] == 7'b1101111) begin
                compare = 3'b100; //jtype
         end else begin
            compare = 3'b111;
         end
    end

endmodule

