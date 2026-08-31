`timescale 1ns / 1ps

module ham_4(input [3:0] in,output wire[2:0] out);
wire [1:0]w1,w2;
assign w1 = in[3]+in[2];
assign w2 = in[1]+in[0];
assign out = w1+w2;
endmodule
