`timescale 1ns / 1ps
module tb_risc_processor;
    // Testbench signals
    reg clk;
    reg rst;
    reg sw;
    wire [15:0] led;
    
    // Instantiate the RISC processor
    risc_processor dut (
        .clk(clk),
        .rst(rst),
        .sw(sw),
        .led(led)
    );
    
    // Clock generation: 10ns period (100MHz)
    initial clk = 0;
    always #5 clk = ~clk;
    
    initial begin
        
        // Initialize
        rst = 1;
        sw = 0;
        #20;
        
        rst = 0;
              
    end
   
    // Monitor for halt condition
    always @(posedge clk) begin
        if (dut.current_state == 3'b000 && !rst) begin  // IDLE state
            $display("*** PROCESSOR HALTED at time %0t, PC=%0d ***", $time, dut.PC);
        end
    end
    
endmodule