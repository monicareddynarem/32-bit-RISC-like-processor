`timescale 1ns / 1ps

module tb_cu;

    // --- Signals Declaration ---
    // Inputs to the Control Unit
    reg [5:0] opcode;
    reg [4:0] fncode;

    // Outputs from the Control Unit (connected as wires)
    wire [3:0] aluOp;
    wire [1:0] brType;
    wire brTrue;
    wire regWrite;
    wire aluSrc;
    wire immSel;
    wire wRegSel;
    wire memRead;
    wire memWrite;
    wire memToReg;
    wire isCmov;
    wire halt;

    // Helper wire to display the instruction currently being tested
    reg [31:0] current_instruction;
    reg [63:0] inst_name;

    // --- Instantiate the Unit Under Test (UUT) ---
    control_unit UUT (
        .opcode(opcode),
        .fncode(fncode),
        .aluOp(aluOp),
        .brType(brType),
        .brTrue(brTrue),
        .regWrite(regWrite),
        .aluSrc(aluSrc),
        .immSel(immSel),
        .wRegSel(wRegSel),
        .memRead(memRead),
        .memWrite(memWrite),
        .memToReg(memToReg),
        .isCmov(isCmov),
        .halt(halt)
    );

    // --- Monitoring Display Setup ---
    initial begin
        $display("--------------------------------------------------------------------------------------------------------------------------------------");
        $display("Time | Instruction | Opcode | Fncode | AluOp | BrType | BrTrue | RegW | AluSrc | ImmSel | WRegSel | MemR | MemW | MemToReg | IsCmov | Halt | Instruction Name");
        $display("--------------------------------------------------------------------------------------------------------------------------------------");
        $monitor("%4t | %h | %6b | %5b | %4b | %2b | %6b | %4b | %6b | %6b | %7b | %4b | %4b | %8b | %6b | %4b | %s",
                 $time, current_instruction, opcode, fncode, aluOp, brType, brTrue, regWrite, aluSrc, immSel, wRegSel, memRead, memWrite, memToReg, isCmov, halt, inst_name);
    end

    // --- Test Stimulus (Applying instructions one by one) ---
    initial begin
        // Initialize inputs to a NOP state
        opcode = 6'b0;
        fncode = 5'b0;
        current_instruction = 32'h00000000;
        inst_name = "IDLE/RESET";

        #10; // Initial delay

        // 1. ADDI Instruction: 000001 00000 00010 00000 00000 101
        // Opcode = 6'b000001 (ADDI), Fncode = 5'b00101 (ignored by control logic)
        // Expected: regWrite=1, aluOp=0000 (ADDI)
        current_instruction = 32'b00000100000000100000000000000101;
        opcode = 6'b000001; // ADDI
        fncode = 5'b00101;
        inst_name = "ADDI (1)";
        #10;

        // 2. ADDI Instruction: 000001 00000 00100 00000 00000 000
        // Opcode = 6'b000001 (ADDI), Fncode = 5'b00000
        // Expected: regWrite=1, aluOp=0000 (ADDI)
        current_instruction = 32'b00000100000000100000000000000000;
        opcode = 6'b000001; // ADDI
        fncode = 5'b00000;
        inst_name = "ADDI (2)";
        #10;

        // 3. R-TYPE ADD Instruction: 000000 00100 00010 00010 00000 00001
        // Opcode = 6'b000000 (R_TYPE), Fncode = 5'b00001 (ADD)
        // Expected: regWrite=1, wRegSel=1, aluSrc=1, aluOp=0000 (ADD=fncode[3:0]-1)
        current_instruction = 32'b00000000100000100001000000000001;
        opcode = 6'b000000; // R_TYPE
        fncode = 5'b00001; // ADD
        inst_name = "R_TYPE (ADD)";
        #10;

        // 4. SUBI Instruction: 000010 00001 00010 00001 00000 001
        // Opcode = 6'b000010 (SUBI), Fncode = 5'b00001
        // Expected: regWrite=1, aluOp=0001 (SUBI)
        current_instruction = 32'b00001000001000010000100000000001;
        opcode = 6'b000010; // SUBI
        fncode = 5'b00001;
        inst_name = "SUBI";
        #10;

        // 5. BPL Instruction: 100010 00001 11111 11111 11111 110
        // Opcode = 6'b100010 (BPL), Fncode = 5'b11110
        // Expected: brTrue=1, brType=10 (BPL opcode[1:0])
        current_instruction = 32'b10001000001111111111111111111110;
        opcode = 6'b100010; // BPL
        fncode = 5'b11110;
        inst_name = "BPL";
        #10;

        // 6. ST Instruction: 010010 00000 00100 00000 00000 000
        // Opcode = 6'b010010 (ST), Fncode = 5'b00000
        // Expected: memWrite=1
        current_instruction = 32'b01001000000001000000000000000000;
        opcode = 6'b010010; // ST
        fncode = 5'b00000;
        inst_name = "ST";
        #10;

        // 7. HALT Instruction: 100100 00000 00000 00000 00000 000
        // Opcode = 6'b100100 (HALT), Fncode = 5'b00000
        // Expected: halt=1
        current_instruction = 32'b10010000000000000000000000000000;
        opcode = 6'b100100; // HALT
        fncode = 5'b00000;
        inst_name = "HALT";
        #10;

        // End the simulation
        #10;
        $finish;
    end

endmodule
