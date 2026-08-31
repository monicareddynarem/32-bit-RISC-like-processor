//Group No:9
//Assignment5-Half adder
//Group Members: Ashok Chandra Ramakurthi(23CS10059), Monica Reddy Narem(23CS10046)

`timescale 1ns / 1ps
//half adder-inputs: A,B
//outputs: S(sum), C(carry)
module halfadder(output wire S,output wire C,input A,input B);
//Sum=A^B
//carry=A&B
and g1(C,A,B);
xor g2(S,A,B);
endmodule
