//Group No:9
//Assignment5-Full adder
//Group Members: Ashok Chandra Ramakurthi(23CS10059), Monica Reddy Narem(23CS10046)
`timescale 1ns / 1ps
//inputs-A,B,cin
module fulladder(output wire Cout,output wire S,input A,input B,input Cin);
wire s1,c1,c2;
//store A^B in s1, A&B in c1
halfadder ha1 (s1,c1,A,B);
//store s1^Cin in S, s1&Cin in c2
halfadder ha2 (S,c2,s1,Cin);
//Cout = c1 | c2
assign Cout = c1 | c2;
endmodule
