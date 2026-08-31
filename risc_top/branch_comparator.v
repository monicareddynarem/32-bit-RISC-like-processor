`timescale 1ns / 1ps

module branch_comparator(input brTrue,input [1:0] brType,input [31:0] rs_out,output reg isBranch);

always @(*) begin
        isBranch = 1'b0;
    if(brTrue) begin
        case (brType)
            2'd0: isBranch = 1'b1;                          // unconditional branch
            2'd1: isBranch = rs_out[31];                    // branch if negative
            2'd2: isBranch = (~rs_out[31]) & |rs_out;       // branch if positive
            2'd3: isBranch = ~|rs_out;                      // branch if zero
            default: isBranch = 1'b0;
        endcase
    end
end

endmodule
