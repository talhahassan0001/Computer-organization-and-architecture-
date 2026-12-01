// Immediate Generator
module ImmediateGenerator(
    input [31:0] instruction,
    input [2:0] imm_sel,
    output reg [31:0] immediate
);
    always @(*) begin
        case (imm_sel)

            // I-TYPE: ADDI and other immediate ALU ops, loads, JALR
            3'b000:
                immediate = {{20{instruction[31]}}, instruction[31:20]};

            // S-TYPE: stores (SB, SH, SW)
            3'b001:
                immediate = {{20{instruction[31]}},
                             instruction[31:25],
                             instruction[11:7]};

            // B-TYPE: branches (BEQ, BNE, BLT, BGE, BLTU, BGEU)
            3'b010:
                immediate = {{19{instruction[31]}},
                             instruction[31],
                             instruction[7],
                             instruction[30:25],
                             instruction[11:8],
                             1'b0};

            // U-TYPE: LUI, AUIPC
            3'b011:
                immediate = {instruction[31:12], 12'b0};

            // J-TYPE: JAL
//The RISC-V jal instruction uses the syntax jal rd, offset to jump PC-relatively and save pc + 4 in rd
            3'b100:
                immediate = {{11{instruction[31]}},
                             instruction[31],
                             instruction[19:12],
                             instruction[20],
                             instruction[30:21],
                             1'b0};

            // Unused imm_sel values
            default:
                immediate = 32'd0;

        endcase
    end
endmodule
