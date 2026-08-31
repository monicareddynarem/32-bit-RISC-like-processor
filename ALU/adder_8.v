`timescale 1ns / 1ps


module adder_8(input wire [7:0] A,input wire [7:0] B,input cin, output wire [7:0] res,output wire [7:0] C);

fulladder f1(C[0],res[0],A[0],B[0],cin);
fulladder f2(C[1],res[1],A[1],B[1],C[0]);
fulladder f3(C[2],res[2],A[2],B[2],C[1]);
fulladder f4(C[3],res[3],A[3],B[3],C[2]);
fulladder f5(C[4],res[4],A[4],B[4],C[3]);
fulladder f6(C[5],res[5],A[5],B[5],C[4]);
fulladder f7(C[6],res[6],A[6],B[6],C[5]);
fulladder f8(C[7],res[7],A[7],B[7],C[6]);

endmodule
