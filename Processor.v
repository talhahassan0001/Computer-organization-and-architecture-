// Top Module (connects all blocks)
module Processor(
    input clk,
    input reset,
    output [31:0] current_pc,
    output [31:0] current_instruction
);
    wire [31:0] pc, pc4, instruction;
    wire [31:0] data_a, data_b, immediate;
    wire [31:0] alu_a, alu_b, alu_result;
    wire [31:0] memory_data, write_back, next_pc;

    wire branch_equal, branch_less;

    wire pc_sel, reg_write, branch_unsigned;
    wire a_sel, b_sel, mem_write;

    wire [2:0] imm_sel;
    wire [3:0] alu_sel;
    wire [1:0] wb_sel;

    assign current_pc = pc;
    assign current_instruction = instruction;

    ProgramCounter PC_UNIT(
        .clk(clk),
        .reset(reset),
        .next_pc(next_pc),
        .pc(pc)
    );

    PCAdder PC_PLUS_4(
        .pc(pc),
        .pc4(pc4)
    );

    InstructionMemory IMEM(
        .addr(pc),
        .instruction(instruction)
    );

    ControlUnit CTRL(
        .instruction(instruction),
        .branch_equal(branch_equal),
        .branch_less(branch_less),
        .pc_sel(pc_sel),
        .imm_sel(imm_sel),
        .reg_write(reg_write),
        .branch_unsigned(branch_unsigned),
        .a_sel(a_sel),
        .b_sel(b_sel),
        .alu_sel(alu_sel),
        .mem_write(mem_write),
        .wb_sel(wb_sel)
    );

    RegisterFile REG_FILE(
        .clk(clk),
        .write_enable(reg_write),
        .read_addr1(instruction[19:15]),
        .read_addr2(instruction[24:20]),
        .write_addr(instruction[11:7]),
        .write_data(write_back),
        .read_data1(data_a),
        .read_data2(data_b)
    );

    ImmediateGenerator IMM_GEN(
        .instruction(instruction),
        .imm_sel(imm_sel),
        .immediate(immediate)
    );

    BranchComparator BRANCH_COMP(
        .A(data_a),
        .B(data_b),
        .unsigned_compare(branch_unsigned),
        .equal(branch_equal),
        .less_than(branch_less)
    );

    assign alu_a = a_sel ? pc : data_a;
    assign alu_b = b_sel ? immediate : data_b;

    ALU ALU_UNIT(
        .A(alu_a),
        .B(alu_b),
        .alu_sel(alu_sel),
        .result(alu_result)
    );

    DataMemory DMEM(
        .clk(clk),
        .mem_write(mem_write),
        .address(alu_result),
        .write_data(data_b),
        .funct3(instruction[14:12]),
        .read_data(memory_data)
    );

    assign write_back = (wb_sel == 2'b00) ? memory_data :
                        (wb_sel == 2'b01) ? alu_result :
                        (wb_sel == 2'b10) ? pc4 : 32'd0;

    assign next_pc = pc_sel ?
                     ((instruction[6:0] == 7'b1100111) ?
                     {alu_result[31:1], 1'b0} : alu_result)
                     : pc4;

endmodule
