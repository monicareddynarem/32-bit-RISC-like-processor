`timescale 1ns / 1ps

module tb_instruction_memory;

    reg clk;
    reg [31:0] addr;
    wire [31:0] out;

    // Instantiate instruction memory
    instruction_memory uut (
        .clk(clk),
        .addr(addr),
        .out(out)
    );

    // Clock generation: 10ns period
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $display("Time | Addr | Instruction (out)");

        // Test instructions with 2-cycle read latency
        addr = 32'd0; #20; $display("%4t | %d    | %b", $time, addr, out); // expected: 00000100000000010000000000000101
        addr = 32'd1; #20; $display("%4t | %d    | %b", $time, addr, out); // expected: 00000100000000100000000000000000
        addr = 32'd2; #20; $display("%4t | %d    | %b", $time, addr, out); // expected: 00000000010000010001000000000001
        addr = 32'd3; #20; $display("%4t | %d    | %b", $time, addr, out); // expected: 00001000001000010000000000000001
        addr = 32'd4; #20; $display("%4t | %d    | %b", $time, addr, out); // expected: 10001000001000001111111111111101
        addr = 32'd5; #20; $display("%4t | %d    | %b", $time, addr, out); // expected: 01001000000000100000000000000000
        addr = 32'd6; #20; $display("%4t | %d    | %b", $time, addr, out); // expected: 10010000000000000000000000000000

        $finish;
    end

endmodule
