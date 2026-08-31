`timescale 1ns / 1ps

module adder_16(input wire [15:0] A,input wire [15:0] B,input cin, output wire [15:0] res,output wire [15:0] C);

adder_8 a1(A[7:0],B[7:0],cin,res[7:0],C[7:0]);
adder_8 a2(A[15:8],B[15:8],C[7],res[15:8],C[15:8]);
endmodule
