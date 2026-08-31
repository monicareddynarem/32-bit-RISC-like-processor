`timescale 1ns / 1ps

module ham_8(input [7:0] in,output wire[3:0] out);
wire [2:0]w1,w2;
ham_4 h1(in[7:4],w1);
ham_4 h2(in[3:0],w2);
assign out = w1+w2;
endmodule
