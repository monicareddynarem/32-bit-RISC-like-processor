`timescale 1ns / 1ps

module ham_32(input [31:0] in,output wire[31:0] out);
wire [4:0]w1,w2;
ham_16 h1(in[31:16],w1);
ham_16 h2(in[15:0],w2);
assign out = w1+w2;
endmodule
