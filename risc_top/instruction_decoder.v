`timescale 1ns / 1ps

module instruction_decoder (
    input [31:0] ins, 
    input [31:0] PC,
    output reg [5:0] opcode,
    output reg [4:0] func, rs, rt, rd,
    output reg [15:0] imm16,
    output reg [25:0] imm26
);

    // Opcodes
    parameter
        R_TYPE = 6'b000000,
        ADDI   = 6'b000001,
        SUBI   = 6'b000010,
        ANDI   = 6'b000011,
        ORI    = 6'b000100,
        XORI   = 6'b000101,
        NORI   = 6'b000110,
        SLI    = 6'b000111,
        SRLI   = 6'b001000,
        SRAI   = 6'b001001,
        SLTI   = 6'b001010,
        SGTI   = 6'b001011,
        NOTI   = 6'b001100,
        INCI   = 6'b001101,
        DECI   = 6'b001110,
        HAMI   = 6'b001111,
        LUI    = 6'b010000,
        LD     = 6'b010001,
        ST     = 6'b010010,
        MOVE   = 6'b010100,
        CMOV   = 6'b010101,
        BR     = 6'b100000,
        BMI    = 6'b100001,
        BPL    = 6'b100010,
        BZ     = 6'b100011,
        HALT   = 6'b100100,
        NOP    = 6'b100101,
        CALL   = 6'b100110;

    always @(*) begin
        // default values
        opcode = ins[31:26];
        func = ins[4:0];
        rs   = ins[25:21];
        rt   = ins[20:16];
        rd   = ins[15:11];
        imm16 = ins[15:0];
        imm26 = ins[25:0];

        case (opcode)
            HALT, NOP: begin
                func = 5'd0;
                rs = 5'd0;
                rt = 5'd0;
                rd = 5'd0;
                imm16 = 16'd0;
                imm26 = 26'd0;
            end

            CALL: begin
                func = 5'd0;
                rs = 5'd0;
                rt = 5'd16;         // $r16
                rd = 5'd0;
                imm16 = PC[15:0];   // store PC lower bits
                imm26 = 26'd0;
            end
        endcase
        
        $display("InstrDecoder: ins=%h => opcode=%b, func=%b, rs=%d, rt=%d, rd=%d, imm16=%h, imm26=%h at time %0t",
        ins, opcode, func, rs, rt, rd, imm16, imm26, $time);
    end

endmodule
