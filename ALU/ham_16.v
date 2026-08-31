`timescale 1ns / 1ps

module ham_16(input [15:0] in,output wire[4:0] out);
wire [3:0]w1,w2;
ham_8 h1(in[15:8],w1);
ham_8 h2(in[7:0],w2);
assign out = w1+w2;
endmodule
