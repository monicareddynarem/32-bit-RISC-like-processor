`timescale 1ns / 1ps

module tb_bram;

    // Testbench signals
    reg         clk;
    reg [31:0]  addr;
    reg [31:0]  memWriteData;
    reg         wea;
    wire [31:0] out;

    // Instantiate the DUT (data_memory)
    data_memory DUT (
        .clk(clk),
        .addr(addr),
        .memWriteData(memWriteData),
        .wea(wea),
        .out(out)
    );

    // Clock generation: 10ns period (100 MHz)
    always #5 clk = ~clk;

    initial begin
        // Initialize
        clk = 0;
        addr = 50;
        memWriteData = 50;
        wea = 0;
        // --- Write data to memory ---
        #20;
        addr = 0; memWriteData = 32'd1; wea = 1; // Write to address 0
        #20;
        addr = 1; memWriteData = 32'd2; wea = 1; // Write to address 1
        #20;
        addr = 2; memWriteData = 32'd5; wea = 1; // Write to address 2
        #20;
        wea = 0; // Disable write

        // --- Read back data ---
        addr = 0; #30;
        $display("Read addr 0: %h (expected A5A5A5A5)", out);
        addr = 1; #30;
        $display("Read addr 1: %h (expected DEADBEEF)", out);
        addr = 3; #30;
        $display("Read addr 2: %h (expected 12345678)", out);

        
    end

endmodule
