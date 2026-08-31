`timescale 1ns / 1ps
module instruction_memory(input clk,input [31:0]addr,output [31:0]out);
wire [5:0]addra=addr[5:0];
ins_mem im(.addra(addra),.clka(clk),.douta(out));
endmodule
