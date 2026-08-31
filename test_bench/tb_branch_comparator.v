`timescale 1ns / 1ps

module tb_branch_comparator;

    reg brTrue;
    reg [1:0] brType;
    reg [31:0] rs_out;
    wire isBranch;

    // Instantiate the module
    branch_comparator uut (
        .brTrue(brTrue),
        .brType(brType),
        .rs_out(rs_out),
        .isBranch(isBranch)
    );

    initial begin
        $display("Time | brTrue | brType | rs_out         | isBranch");

        // Test 1: brTrue = 0, branch should be 0 regardless of type
        brTrue = 1'b0; brType = 2'd0; rs_out = 32'd0; #10;
        $display("%4t | %b       | %b      | %h | %b", $time, brTrue, brType, rs_out, isBranch); // expected 0

        // Test 2: unconditional branch (type 0)
        brTrue = 1'b1; brType = 2'd0; rs_out = 32'd123; #10;
        $display("%4t | %b       | %b      | %h | %b", $time, brTrue, brType, rs_out, isBranch); // expected 1

        // Test 3: branch if negative (type 1)
        brTrue = 1'b1; brType = 2'd1; rs_out = 32'hFFFF_FF00; #10; // negative
        $display("%4t | %b       | %b      | %h | %b", $time, brTrue, brType, rs_out, isBranch); // expected 1
        rs_out = 32'h0000_0100; #10; // positive
        $display("%4t | %b       | %b      | %h | %b", $time, brTrue, brType, rs_out, isBranch); // expected 0

        // Test 4: branch if positive (type 2)
        brType = 2'd2; rs_out = 32'h0000_0100; #10; // positive
        $display("%4t | %b       | %b      | %h | %b", $time, brTrue, brType, rs_out, isBranch); // expected 1
        rs_out = 32'hFFFF_FF00; #10; // negative
        $display("%4t | %b       | %b      | %h | %b", $time, brTrue, brType, rs_out, isBranch); // expected 0

        // Test 5: branch if zero (type 3)
        brType = 2'd3; rs_out = 32'd0; #10;
        $display("%4t | %b       | %b      | %h | %b", $time, brTrue, brType, rs_out, isBranch); // expected 1
        rs_out = 32'd5; #10;
        $display("%4t | %b       | %b      | %h | %b", $time, brTrue, brType, rs_out, isBranch); // expected 0

        $finish;
    end

endmodule
