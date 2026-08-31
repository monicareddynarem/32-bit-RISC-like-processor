`timescale 1ns / 1ps

module risc_processor(
    input  wire        clk,
    input  wire        rst,
    input  wire        sw,        // switch to select led display
    output reg [15:0] led
);
//change the result register in line 146 to 5'd2 for booth multiplier.
//change the result register in line 146 to 5'd3 for ham.
    parameter IDLE          = 3'b000,
              RUN_FETCH     = 3'b001,
              INST_MEM_WAIT = 3'b010,
              RUN_EXECUTE   = 3'b011,
              MEM_WAIT      = 3'b100,
              WRITEBACK     = 3'b101;
    
    reg [2:0] current_state;
    reg [1:0] mem_wait_count;      // 2-cycle latency counter
    reg [31:0] PC;

    reg [31:0] ins_reg;
    reg [31:0] rs_data_reg, rt_data_reg;
    reg [31:0] alu_res_reg;
    reg [31:0] mem_data_reg;

    wire [31:0] ins;
    wire [31:0] rs_out, rt_out;
    wire [5:0] opcode;
    wire [4:0] func, rs, rt, rd;
    wire [15:0] imm16;
    wire [25:0] imm26;
    wire [31:0] alu_out, final_imm;
    wire [31:0] alu_ina, alu_inb,alu_ina_f,alu_inb_f;
    wire [4:0] dest_reg;
    wire [31:0] cmov_out;
    wire regWrite, wRegSel, aluSrc, brTrue, isBranch, memRead, memWrite, memToReg,isCmov;
    wire immSel, halt;
    wire [1:0] brType;
    wire [3:0] aluOp;
    wire [31:0] Rdin;
    wire [31:0] mem_out; 


    always @(posedge clk or posedge rst) begin
        if (rst) begin
            current_state <= RUN_FETCH;
            mem_wait_count <= 2'd0;
            PC <= 32'd0;
        end else begin
            case(current_state)
                IDLE: begin
                    current_state <= IDLE;
                    if(sw)led<=rt_out[31:16];
                    else led<=rt_out[15:0];
                end

                RUN_FETCH: begin
                    mem_wait_count <= 0;
                    current_state <= INST_MEM_WAIT;
                end

                INST_MEM_WAIT: begin
                    if(mem_wait_count == 2'd2) begin
                        ins_reg <= ins;
                        rs_data_reg <= rs_out;
                        rt_data_reg <= rt_out;

                        // Halt instruction check (opcode 100100)
                        if(ins[31:26] == 6'b100100)
                            current_state <= IDLE;
                        else
                            current_state <= RUN_EXECUTE;
                    end else begin
                        mem_wait_count <= mem_wait_count + 1;
                        current_state <= INST_MEM_WAIT;
                    end
                end

                RUN_EXECUTE: begin
                    alu_res_reg <= alu_out;
                    if(memRead || memWrite) begin
                        mem_wait_count <= 0;
                        current_state <= MEM_WAIT;
                    end else if(isBranch) begin
                        PC <= alu_out;
                        current_state <= RUN_FETCH;
                    end else begin
                        current_state <= WRITEBACK;
                    end
                end

                MEM_WAIT: begin
                    if(mem_wait_count == 2'd2) begin
                        mem_data_reg <= mem_out;
                        current_state <= WRITEBACK;
                    end else begin
                        mem_wait_count <= mem_wait_count + 1;
                        current_state <= MEM_WAIT;
                    end
                end

                WRITEBACK: begin
                    if(~isBranch) PC <= PC + 1; 
                    current_state <= RUN_FETCH;
                end

            endcase
        end
    end

instruction_memory imem(.clk(clk),.addr(PC),.out(ins));
    
   instruction_decoder id_dec(
        .ins(ins_reg),
        .PC(PC),
        .opcode(opcode),
        .func(func),
        .rs(rs),
        .rt(rt),
        .rd(rd),
        .imm16(imm16),
        .imm26(imm26)
    );

    control_unit cu(
        .opcode(opcode),
        .fncode(func),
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

    assign dest_reg = wRegSel ? rd : rt;
    wire [4:0] rs_addr = (current_state == INST_MEM_WAIT) ? ins[25:21] : rs;
    //for booth multiplier change to R2
    wire [4:0] rt_addr = (current_state == IDLE) ? 5'd2 : ((current_state == INST_MEM_WAIT) ? ins[20:16] : rt);
   
    reg_bank regfile(
        .clk(clk),
        .rst(rst),
        .regWrite(regWrite && (current_state == WRITEBACK)),
        .rs(rs_addr),
        .rt(rt_addr),
        .rd(dest_reg),
        .writeData(Rdin),
        .rs_out(rs_out),
        .rt_out(rt_out)
    );

    ALU alu_unit(
        .A(alu_ina_f),
        .B(alu_inb_f),
        .fselect(aluOp),
        .out(alu_out)
    );

    wire [31:0] imm16_ext = {{16{imm16[15]}}, imm16};
    wire [31:0] imm26_ext = {{6{imm26[25]}}, imm26};
    assign final_imm = immSel ? imm26_ext : imm16_ext;

    assign alu_ina =  brTrue ? PC : rs_data_reg;
    
    assign alu_inb = aluSrc ? rt_data_reg : final_imm;

    assign Rdin = memToReg ? mem_data_reg : alu_res_reg;
    assign cmov_out = (rs_data_reg < rt_data_reg) ? rs_data_reg : rt_data_reg;
    assign alu_ina_f= isCmov ? 32'd0 : alu_ina;
    assign alu_inb_f= isCmov ? cmov_out : alu_inb;
    
 branch_comparator br(.brTrue(brTrue),.brType(brType),.rs_out(rs_data_reg),.isBranch(isBranch));

 data_memory dmem(.clk(clk),.addr(alu_res_reg),.memWriteData(rt_data_reg),
        .wea(memWrite && (current_state == MEM_WAIT)),.out(mem_out));

endmodule
