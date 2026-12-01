// Testbench
module Processor_tb;

    reg clk;
    reg reset;

    wire [31:0] pc;
    wire [31:0] instruction;

    Processor DUT(
        .clk(clk),
        .reset(reset),
        .current_pc(pc),
        .current_instruction(instruction)
    );

    // registers and data memory copied to wires so they show up in the waveform
    wire [31:0] x1 = DUT.REG_FILE.registers[1];
    wire [31:0] x2 = DUT.REG_FILE.registers[2];
    wire [31:0] x3 = DUT.REG_FILE.registers[3];
    wire [31:0] x4 = DUT.REG_FILE.registers[4];
    wire [31:0] x5 = DUT.REG_FILE.registers[5];
    wire [31:0] x6 = DUT.REG_FILE.registers[6];
    wire [31:0] x7 = DUT.REG_FILE.registers[7];
    wire [31:0] x8 = DUT.REG_FILE.registers[8];
    wire [31:0] x9 = DUT.REG_FILE.registers[9];
    wire [31:0] x10 = DUT.REG_FILE.registers[10];
    wire [31:0] x11 = DUT.REG_FILE.registers[11];
    wire [31:0] x12 = DUT.REG_FILE.registers[12];
    wire [31:0] x13 = DUT.REG_FILE.registers[13];
    wire [31:0] x14 = DUT.REG_FILE.registers[14];
    wire [31:0] x15 = DUT.REG_FILE.registers[15];
    wire [31:0] x16 = DUT.REG_FILE.registers[16];
    wire [31:0] x17 = DUT.REG_FILE.registers[17];
    wire [31:0] x18 = DUT.REG_FILE.registers[18];
    wire [31:0] x19 = DUT.REG_FILE.registers[19];
    wire [31:0] x20 = DUT.REG_FILE.registers[20];
    wire [31:0] x21 = DUT.REG_FILE.registers[21];
    wire [31:0] x22 = DUT.REG_FILE.registers[22];
    wire [31:0] x23 = DUT.REG_FILE.registers[23];
    wire [31:0] x24 = DUT.REG_FILE.registers[24];
    wire [31:0] x25 = DUT.REG_FILE.registers[25];
    wire [31:0] x26 = DUT.REG_FILE.registers[26];
    wire [31:0] x27 = DUT.REG_FILE.registers[27];
    wire [31:0] x28 = DUT.REG_FILE.registers[28];
    wire [31:0] x29 = DUT.REG_FILE.registers[29];
    wire [31:0] x30 = DUT.REG_FILE.registers[30];
    wire [31:0] x31 = DUT.REG_FILE.registers[31];

    wire [31:0] mem_word0 = {DUT.DMEM.bytes[3],  DUT.DMEM.bytes[2],  DUT.DMEM.bytes[1],  DUT.DMEM.bytes[0]};
    wire [31:0] mem_word5 = {DUT.DMEM.bytes[23], DUT.DMEM.bytes[22], DUT.DMEM.bytes[21], DUT.DMEM.bytes[20]};
    wire [15:0] mem_half6 = {DUT.DMEM.bytes[25], DUT.DMEM.bytes[24]};

    // clock
    initial clk = 0;
    always #5 clk = ~clk;

    // waveform
    initial begin
        $dumpfile("processor.vcd");
        $dumpvars(0, Processor_tb);
    end

    // reset and instructions
    initial begin
        reset = 1;

        DUT.IMEM.memory[0] = 32'h00548413; 
        DUT.IMEM.memory[1] = 32'h01400113; 
        DUT.IMEM.memory[2] = 32'h002081B3; 
        DUT.IMEM.memory[3] = 32'h40110233; 
        DUT.IMEM.memory[4] = 32'h0020F2B3; 
        DUT.IMEM.memory[5] = 32'h0020E333; 
        DUT.IMEM.memory[6] = 32'h0020C3B3; 
        DUT.IMEM.memory[7] = 32'h00409433; 
        DUT.IMEM.memory[8] = 32'hFF000493; 
        DUT.IMEM.memory[9] = 32'h00400593; 
        DUT.IMEM.memory[10] = 32'h00B4D533; 
        DUT.IMEM.memory[11] = 32'h40B4D633; 
        DUT.IMEM.memory[12] = 32'h0014A6B3; 
        DUT.IMEM.memory[13] = 32'h0014B733; 
        DUT.IMEM.memory[14] = 32'h0004A793; 
        DUT.IMEM.memory[15] = 32'h0014B813; 
        DUT.IMEM.memory[16] = 32'h0FF0C893; 
        DUT.IMEM.memory[17] = 32'h0700E913; 
        DUT.IMEM.memory[18] = 32'h00F1F993; 
        DUT.IMEM.memory[19] = 32'h00309A13; 
        DUT.IMEM.memory[20] = 32'h0044DA93; 
        DUT.IMEM.memory[21] = 32'h4044DB13; 
        DUT.IMEM.memory[22] = 32'h12345BB7; 
        DUT.IMEM.memory[23] = 32'h00001C17; 
        DUT.IMEM.memory[24] = 32'h00302023; 
        DUT.IMEM.memory[25] = 32'h00002283; 
        DUT.IMEM.memory[26] = 32'hDEADC337; 
        DUT.IMEM.memory[27] = 32'hEEF30313; 
        DUT.IMEM.memory[28] = 32'h00602A23; 
        DUT.IMEM.memory[29] = 32'h01400383; 
        DUT.IMEM.memory[30] = 32'h01404403; 
        DUT.IMEM.memory[31] = 32'h01401503; 
        DUT.IMEM.memory[32] = 32'h01405583; 
        DUT.IMEM.memory[33] = 32'h0AA00613; 
        DUT.IMEM.memory[34] = 32'h00C00AA3; 
        DUT.IMEM.memory[35] = 32'h01402683; 
        DUT.IMEM.memory[36] = 32'h00C01C23; 
        DUT.IMEM.memory[37] = 32'h01805703; 
        DUT.IMEM.memory[38] = 32'h01600783; 
        DUT.IMEM.memory[39] = 32'h01704803; 
        DUT.IMEM.memory[40] = 32'h00000213; 
        DUT.IMEM.memory[41] = 32'h00108463; 
        DUT.IMEM.memory[42] = 32'h06420213; 
        DUT.IMEM.memory[43] = 32'h00209463; 
        DUT.IMEM.memory[44] = 32'h06420213; 
        DUT.IMEM.memory[45] = 32'h0014C463; 
        DUT.IMEM.memory[46] = 32'h06420213; 
        DUT.IMEM.memory[47] = 32'h0090D463; 
        DUT.IMEM.memory[48] = 32'h06420213; 
        DUT.IMEM.memory[49] = 32'h0090E463; 
        DUT.IMEM.memory[50] = 32'h06420213;
        DUT.IMEM.memory[51] = 32'h0014F463; 
        DUT.IMEM.memory[52] = 32'h06420213; 
        DUT.IMEM.memory[53] = 32'h00109463; 
        DUT.IMEM.memory[54] = 32'h00120213; 
        DUT.IMEM.memory[55] = 32'h00208463; 
        DUT.IMEM.memory[56] = 32'h00120213; 
        DUT.IMEM.memory[57] = 32'h0090C463; 
        DUT.IMEM.memory[58] = 32'h00120213; 
        DUT.IMEM.memory[59] = 32'h0014D463; 
        DUT.IMEM.memory[60] = 32'h00120213; 
        DUT.IMEM.memory[61] = 32'h0014E463; 
        DUT.IMEM.memory[62] = 32'h00120213; 
        DUT.IMEM.memory[63] = 32'h0090F463; 
        DUT.IMEM.memory[64] = 32'h00120213; 
        DUT.IMEM.memory[65] = 32'h008008EF; 
        DUT.IMEM.memory[66] = 32'h06300213; 
        DUT.IMEM.memory[67] = 32'h00000917; 
        DUT.IMEM.memory[68] = 32'h00D909E7; 
        DUT.IMEM.memory[69] = 32'h06300213; 
        DUT.IMEM.memory[70] = 32'h00300A13; 
        DUT.IMEM.memory[71] = 32'hFFFA0A13; 
        DUT.IMEM.memory[72] = 32'hFE0A1EE3; 
        DUT.IMEM.memory[73] = 32'h00548413; 

        #12 reset = 0;

        #784;
       
    end

endmodule
