`timescale 1ns / 1ps

module tb_ALU;

    // Inputs
    reg [31:0] A;
    reg [31:0] B;
    reg [3:0] fselect;

    // Output
    wire [31:0] out;

    // Instantiate ALU
    ALU uut (
        .A(A),
        .B(B),
        .fselect(fselect),
        .out(out)
    );

    initial begin
        $display("Time | fselect | A        | B        | out");
        $monitor("%0t | %0d      | %h | %h | %h", $time, fselect, A, B, out);

        // Test ADD: 10 + 20 = 30
        A = 32'd10; B = 32'd20; fselect = 4'd0; 
        // Expected out = 32'd30
        #10;

        // Test SUB: 10 - 20 = -10 (0xFFFFFFF6)
        fselect = 4'd1;
        // Expected out = 32'hFFFF_FFF6
        #10;

        // Test AND: 10 & 20 = 0
        fselect = 4'd2;
        // Expected out = 32'd0
        #10;

        // Test OR: 10 | 20 = 30
        fselect = 4'd3;
        // Expected out = 32'd30
        #10;

        // Test XOR: 10 ^ 20 = 30
        fselect = 4'd4;
        // Expected out = 32'd30
        #10;

        // Test NOR: ~(10 | 20) = 0xFFFFFFE1
        fselect = 4'd5;
        // Expected out = 32'hFFFF_FFE1
        #10;

        // Test SLL: 3 << 2 = 12
        A = 32'h0000_0003; B = 32'd2; fselect = 4'd6;
        // Expected out = 32'd12
        #10;

        // Test SRL: 3 >> 2 = 0
        fselect = 4'd7;
        // Expected out = 32'd0
        #10;

        // Test SRA: 0xFFFFFFFC >>> 2 = 0xFFFFFFF; arithmetic shift
        A = 32'hFFFF_FFFC; B = 32'd2; fselect = 4'd8;
        // Expected out = 32'hFFFF_FFFF
        #10;

        // Test SLT: 5 < 10 = 1
        A = 32'd5; B = 32'd10; fselect = 4'd9;
        // Expected out = 32'd1
        #10;

        // Test SGT: 5 > 10 = 0
        fselect = 4'd10;
        // Expected out = 32'd0
        #10;

        // Test NOT: ~0x0F0F0F0F = 0xF0F0F0F0
        B = 32'h0F0F_0F0F; fselect = 4'd11;
        // Expected out = 32'hF0F0_F0F0
        #10;

        // Test INC: 100 + 1 = 101
        B = 32'd100; fselect = 4'd12;
        // Expected out = 32'd101
        #10;

        // Test DEC: 100 - 1 = 99
        fselect = 4'd13;
        // Expected out = 32'd99
        #10;

        // Test HAMMING: B=0xF0F0F0F0 has 16 ones
        B = 32'hF0F0_F0F0; fselect = 4'd14;
        // Expected out = 32'd16
        #10;

        // Test LUI: B << 16 = 0x12340000
        B = 32'h0000_1234; fselect = 4'd15;
        // Expected out = 32'h1234_0000
        #10;

        $finish;
    end

endmodule
