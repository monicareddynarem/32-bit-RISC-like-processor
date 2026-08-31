`timescale 1ns / 1ps

module control_unit (
    input [5:0] opcode,
    input [4:0] fncode,
    
    output reg [3:0] aluOp,
    output reg [1:0] brType,
    output reg brTrue,
    output reg regWrite,aluSrc,immSel,
    output reg wRegSel, memRead, memWrite,memToReg,isCmov,
    output reg halt
);
    
    parameter
        R_TYPE = 6'b000000,
        ADDI = 6'b000001,
        SUBI = 6'b000010,
        ANDI = 6'b000011,
        ORI = 6'b000100,
        XORI = 6'b000101,
        NORI = 6'b000110,
        SLI = 6'b000111,
        SRLI = 6'b001000,
        SRAI = 6'b001001,
        SLTI = 6'b001010,
        SGTI = 6'b001011,
        NOTI = 6'b001100,
        INCI = 6'b001101,
        DECI = 6'b001110,
        HAMI = 6'b001111,
        LUI = 6'b010000,
        LD = 6'b010001,
        ST = 6'b010010,
        MOVE = 6'b010100,
        CMOV = 6'b010101,
        BR = 6'b100000,
        BMI = 6'b100001,
        BPL = 6'b100010,
        BZ = 6'b100011,
        HALT = 6'b100100,
        NOP = 6'b100101,
        CALL = 6'b100110;


always @(*) begin
    // Default control signal values (NOP behavior)
    regWrite   = 1'b0;    // reg_wr_en
    wRegSel    = 1'b0;    // reg_out
    immSel     = 1'b0;    // immdt_sel
    brType      = 2'b00;    // b_sel
    aluSrc     = 1'b0;    // alu_src_a
    memRead    = 1'b0;    // mem_rd
    memWrite   = 1'b0;    // mem_wr
    memToReg   = 1'b0;    // mem_to_reg
    brTrue       = 1'b0;    // is_branch
    halt       = 1'b0;    // is_halt
    aluOp      = 4'b0;    // alu_funct
    isCmov     = 1'b0;

    case (opcode)
        R_TYPE: begin
            regWrite   = 1'b1;
            wRegSel    = 1'b1;
            aluSrc=1'b1;
            aluOp      = fncode[3:0]-1;
        end
        
        // --- I-Type ALU Instructions ---
        ADDI:  begin regWrite=1'b1; aluOp=opcode[3:0]-1; end
        SUBI:  begin regWrite=1'b1; aluOp=opcode[3:0]-1; end
        ANDI:  begin regWrite=1'b1; aluOp=opcode[3:0]-1; end
        ORI:   begin regWrite=1'b1; aluOp=opcode[3:0]-1; end
        XORI:  begin regWrite=1'b1; aluOp=opcode[3:0]-1; end
        SLI:   begin regWrite=1'b1; aluOp=opcode[3:0]-1; end
        SRLI:  begin regWrite=1'b1; aluOp=opcode[3:0]-1; end
        SRAI:  begin regWrite=1'b1; aluOp=opcode[3:0]-1; end
        SLTI:  begin regWrite=1'b1; aluOp=opcode[3:0]-1; end
        SGTI:  begin regWrite=1'b1; aluOp=opcode[3:0]-1;end
        NOTI:  begin regWrite=1'b1; aluOp=opcode[3:0]-1;end
        INCI:  begin regWrite=1'b1; aluOp=opcode[3:0]-1; end
        DECI:  begin regWrite=1'b1; aluOp=opcode[3:0]-1; end
        HAMI:  begin regWrite=1'b1; aluOp=opcode[3:0]-1; end
        
        
        LUI:   begin regWrite=1'b1; aluOp=4'b1111; end

        // --- Memory Instructions ---
        LD: begin
            memRead=1'b1;
            regWrite=1'b1;
            memToReg=1'b1;
        end
        
        ST: begin
           memWrite=1'b1;
        end

        // --- Special Instructions ---
        MOVE: begin
            aluSrc=1'b1;
            wRegSel=1'b1;
            regWrite=1'b1;
        end
        
        CMOV: begin
            aluSrc=1'b1;
            wRegSel=1'b1;
            regWrite=1'b1;
            isCmov=1'b1;
        end

        // --- Control Flow Instructions ---
        BMI: begin
           brTrue=1'b1;
           brType=opcode[1:0];
        end
        
        BZ: begin
           brTrue=1'b1;
           brType=opcode[1:0];
        end
        
        BPL: begin
           brTrue=1'b1;
           brType=opcode[1:0];
        end
        
        BR: begin
           brTrue=1'b1;
           brType=2'b00;
           immSel=1'b1;
        end
        
        
        HALT: begin
        halt=1'b1;
        end
        
        NOP: begin
        end
        
        CALL:begin
        regWrite=1'b1;
        end
        
        default: begin
        end
    endcase
    
        $display("ControlUnit: opcode=%b, fn=%b, regWrite=%b, aluOp=%b, memRead=%b, memWrite=%b, aluSrc=%b, immSel=%b, brType=%b, brTrue=%b, memToReg=%b, wRegSel=%b at time %0t",
             opcode, fncode, regWrite, aluOp, memRead, memWrite, aluSrc, immSel, brType, brTrue, memToReg, wRegSel, $time);
end

endmodule