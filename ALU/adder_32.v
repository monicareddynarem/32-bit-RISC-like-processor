`timescale 1ns / 1ps

module adder_32(input wire [31:0] A,input wire [31:0] B,input cin,output wire [31:0] res);
wire [31:0]B1;
wire [31:0] C;
assign B1=B^{32{cin}};
adder_16 a2(A[15:0],B1[15:0],cin,res[15:0],C[15:0]);
adder_16 a3(A[31:16],B1[31:16],C[15],res[31:16],C[31:16]);
endmodule
