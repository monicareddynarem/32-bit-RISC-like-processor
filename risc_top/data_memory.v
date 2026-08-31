`timescale 1ns / 1ps

module data_memory(input clk, input [31:0]addr,input [31:0] memWriteData, input wea,output [31:0]out );
wire [5:0]addra=addr[5:0];

data_mem dm(.addra(addra),.clka(clk),.dina(memWriteData),.douta(out),.wea(wea));
endmodule
