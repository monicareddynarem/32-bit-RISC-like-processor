`timescale 1ns / 1ps

module reg_bank(
    input  wire        clk,      // clock
    input  wire        rst,      // global reset
    input  wire        regWrite,     // write enable signal
    
    input  wire [4:0]  rs,     // read port 1
    input  wire [4:0]  rt,     // read port 2
    input  wire [4:0]  rd,     // write port
    output reg [31:0] rs_out,        // read data 1
    output reg [31:0] rt_out,        // read data 2
    input  wire [31:0] writeData       // data to write
);
    reg [31:0] R [31:0];
    integer i;

//sp-10000
initial begin
R[16]=32'd63;
end
    
    always @(*) begin
     rs_out=R[rs];
     rt_out=R[rt];
    $display("RegBank Read: rs=%0d => %h, rt=%0d => %h at time %0t", rs, R[rs], rt, R[rt], $time);
    end

    
    
    always @(posedge clk) begin
        if (rst) begin
            for (i = 0; i < 32; i = i + 1)
                R[i] <= 32'd0;
        end
        else if (regWrite) begin
            if (rd != 5'd0)begin
                R[rd] <= writeData;
                $display("RegBank Write: Time=%0t | Write R[%d] <= %h", $time, rd, writeData);
        end
        end
    end

endmodule
