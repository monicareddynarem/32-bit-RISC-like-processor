`timescale 1ns / 1ps

module tb_instruction_decoder;

    reg [31:0] ins;
    reg [31:0] PC;
    wire [5:0] opcode;
    wire [4:0] func, rs, rt, rd;
    wire [15:0] imm16;
    wire [25:0] imm26;

    // Instantiate the DUT
    instruction_decoder uut (
        .ins(ins),
        .PC(PC),
        .opcode(opcode),
        .func(func),
        .rs(rs),
        .rt(rt),
        .rd(rd),
        .imm16(imm16),
        .imm26(imm26)
    );

    // Instruction memory (from your .coe file)
    reg [31:0] instr_mem [0:6];

    initial begin
        instr_mem[0] = 32'b00000100000000010000000000000101; // ADDI r1, r0, 5
        instr_mem[1] = 32'b00000100000000100000000000000000; // ADDI r2, r0, 0
        instr_mem[2] = 32'b00000000010000010001000000000001; // ADD r1, r2, r1
        instr_mem[3] = 32'b00001000001000010000000000000001; // SUBI r1, r1, 1
        instr_mem[4] = 32'b10001000001000001111111111111101; // BPL r1, -3
        instr_mem[5] = 32'b01001000000000100000000000000000; // ST r0 -> MEM[r2]
        instr_mem[6] = 32'b10010000000000000000000000000000; // HALT
    end

    // Simulation
    integer i;
    initial begin
        PC = 0;
        $display("Time | PC | Instruction (Binary)                          | Opcode | rs | rt | rd | imm16(hex) | Meaning");
        $display("-------------------------------------------------------------------------------------------------------------");

        for (i = 0; i < 7; i = i + 1) begin
            ins = instr_mem[i];
            PC = i * 4;
            #1; // small delay to let decoder evaluate

            // Display decoded fields
            $write("%4t | %2d | %b | %b | %2d | %2d | %2d | %h | ",
                   $time, PC, ins, opcode, rs, rt, rd, imm16);

            // Describe instruction behavior
            case (opcode)
                6'b000001: $display("ADDI  r%0d = r%0d + %0d", rt, rs, imm16);
                6'b000000: $display("R-TYPE (func=%b) likely ADD r%0d, r%0d, r%0d", func, rd, rs, rt);
                6'b000010: $display("SUBI  r%0d = r%0d - %0d", rt, rs, imm16);
                6'b100010: $display("BPL   if (r%0d > 0) PC = PC + %0d", rs, $signed(imm16));
                6'b010010: $display("ST    MEM[r%0d] = r%0d", imm16[4:0], rs); // simplified
                6'b100100: $display("HALT  Stop execution");
                default:   $display("Unknown or NOP");
            endcase

            #10; // wait 10ns before next instruction decode
        end

        $finish;
    end

endmodule
