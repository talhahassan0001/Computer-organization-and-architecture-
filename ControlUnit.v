// Control Unit
module ControlUnit(
    input [31:0] instruction,
    input branch_equal,
    input branch_less,
    output reg pc_sel,
    output reg [2:0] imm_sel,
    output reg reg_write,
    output reg branch_unsigned,
    output reg a_sel,
    output reg b_sel,
    output reg [3:0] alu_sel,
    output reg mem_write,
    output reg [1:0] wb_sel
);
    wire [6:0] opcode = instruction[6:0];
    wire [2:0] funct3 = instruction[14:12];
    wire funct7_bit5 = instruction[30];

    reg [3:0] decoded_alu;

    always @(*) begin
        case (funct3)

            3'b000:
                decoded_alu = (opcode == 7'b0110011 &&
                                funct7_bit5) ? 4'b0001 : 4'b0000;

            3'b001: decoded_alu = 4'b0010;
            3'b010: decoded_alu = 4'b0011;
            3'b011: decoded_alu = 4'b0100;
            3'b100: decoded_alu = 4'b0101;
            3'b101: decoded_alu = funct7_bit5 ? 4'b0111 : 4'b0110;
            3'b110: decoded_alu = 4'b1000;
            3'b111: decoded_alu = 4'b1001;

            default: decoded_alu = 4'b0000;

        endcase
    end

    always @(*) begin

        pc_sel = 1'b0;
        imm_sel = 3'b000;
        reg_write = 1'b0;
        branch_unsigned = 1'b0;
        a_sel = 1'b0;
        b_sel = 1'b0;
        alu_sel = 4'b0000;
        mem_write = 1'b0;
        wb_sel = 2'b01;

        case (opcode)

            // R-TYPE
            7'b0110011: begin
                reg_write = 1'b1;
                alu_sel = decoded_alu;
            end

            // I-TYPE
            7'b0010011: begin
                reg_write = 1'b1;
                b_sel = 1'b1;
                imm_sel = 3'b000;
                alu_sel = decoded_alu;
            end

            // LOAD
            7'b0000011: begin
                reg_write = 1'b1;
                b_sel = 1'b1;
                imm_sel = 3'b000;
                alu_sel = 4'b0000;
                wb_sel = 2'b00;
            end

            // STORE
            7'b0100011: begin
                b_sel = 1'b1;
                imm_sel = 3'b001;
                alu_sel = 4'b0000;
                mem_write = 1'b1;
            end

            // BRANCH
            7'b1100011: begin
                a_sel = 1'b1;
                b_sel = 1'b1;
                imm_sel = 3'b010;
                alu_sel = 4'b0000;

                case (funct3)

                    3'b000: pc_sel = branch_equal;
                    3'b001: pc_sel = !branch_equal;

                    3'b100: begin
                        branch_unsigned = 1'b0;
                        pc_sel = branch_less;
                    end

                    3'b101: begin
                        branch_unsigned = 1'b0;
                        pc_sel = !branch_less;
                    end

                    3'b110: begin
                        branch_unsigned = 1'b1;
                        pc_sel = branch_less;
                    end

                    3'b111: begin
                        branch_unsigned = 1'b1;
                        pc_sel = !branch_less;
                    end

                    default: pc_sel = 1'b0;

                endcase
            end

            // JAL
            7'b1101111: begin
                pc_sel = 1'b1;
                imm_sel = 3'b100;
                reg_write = 1'b1;
                a_sel = 1'b1;
                b_sel = 1'b1;
                alu_sel = 4'b0000;
                wb_sel = 2'b10;
            end

            // JALR
            7'b1100111: begin
                pc_sel = 1'b1;
                imm_sel = 3'b000;
                reg_write = 1'b1;
                b_sel = 1'b1;
                alu_sel = 4'b0000;
                wb_sel = 2'b10;
            end

            // LUI
            7'b0110111: begin
                reg_write = 1'b1;
                imm_sel = 3'b011;
                b_sel = 1'b1;
                alu_sel = 4'b1010;
            end

            // AUIPC
            7'b0010111: begin
                reg_write = 1'b1;
                imm_sel = 3'b011;
                a_sel = 1'b1;
                b_sel = 1'b1;
                alu_sel = 4'b0000;
            end

            default: begin
            end

        endcase
    end
endmodule
