`timescale 1ns / 1ps

module tb_reg_bank;

    // Testbench signals
    reg clk;
    reg rst;
    reg regWrite;
    reg [4:0] rs, rt, rd;
    reg [31:0] writeData;
    wire [31:0] rs_out, rt_out;

    // Instantiate the reg_bank module
    reg_bank uut (
        .clk(clk),
        .rst(rst),
        .regWrite(regWrite),
        .rs(rs),
        .rt(rt),
        .rd(rd),
        .rs_out(rs_out),
        .rt_out(rt_out),
        .writeData(writeData)
    );

    // Clock generation: toggle every 5 ns ? 10 ns period (100 MHz)
    always #5 clk = ~clk;

    initial begin
        // Initialize signals
        clk = 0;
        rst = 0;
        regWrite = 0;
        rs = 0;
        rt = 0;
        rd = 0;
        writeData = 0;

        // Apply reset
        $display("=== Applying Reset ===");
        rst = 1;
        #10;
        rst = 0;
        #10;

        // ----------------------------
        // WRITE PHASE
        // ----------------------------
        $display("=== Starting Write Phase ===");
        regWrite = 1;

        // Write 0xAAAA_BBBB into R1
        rd = 5'd1;
        writeData = 32'hAAAA_BBBB;
        #10;

        // Write 0x1234_5678 into R2
        rd = 5'd2;
        writeData = 32'h1234_5678;
        #10;

        // Write 0xDEAD_BEEF into R3
        rd = 5'd3;
        writeData = 32'hDEAD_BEEF;
        #10;

        // Write 0xFACE_CAFE into R4
        rd = 5'd4;
        writeData = 32'hFACE_CAFE;
        #10;

        regWrite = 0; // stop writing
        #10;

        // ----------------------------
        // READ PHASE
        // ----------------------------
        $display("=== Starting Read Phase ===");

        // Read R1 and R2
        rs = 5'd1;
        rt = 5'd2;
        #10;
        $display("Time=%0t | R[%0d]=%h | R[%0d]=%h", $time, rs, rs_out, rt, rt_out);

        // Read R3 and R4
        rs = 5'd3;
        rt = 5'd4;
        #10;
        $display("Time=%0t | R[%0d]=%h | R[%0d]=%h", $time, rs, rs_out, rt, rt_out);

        // Read R0 (should remain zero)
        rs = 5'd0;
        rt = 5'd0;
        #10;
        $display("Time=%0t | R[0]=%h (expected 0)", $time, rs_out);

        $display("=== Test Completed ===");
        #10;
        $stop;
    end

endmodule
