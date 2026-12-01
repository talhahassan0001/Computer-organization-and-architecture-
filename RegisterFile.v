// Register File
module RegisterFile(
    input clk,
    input write_enable,
    input [4:0] read_addr1,
    input [4:0] read_addr2,
    input [4:0] write_addr,
    input [31:0] write_data,
    output [31:0] read_data1,
    output [31:0] read_data2
);
    reg [31:0] registers [0:31];

    initial begin
        registers[0] = 32'd0;
        registers[1] = 32'd0;
        registers[2] = 32'd0;
        registers[3] = 32'd0;
        registers[4] = 32'd0;
        registers[5] = 32'd0;
        registers[6] = 32'd0;
        registers[7] = 32'd0;
        registers[8] = 32'd0;
        registers[9] = 32'd0;
        registers[10] = 32'd0;
        registers[11] = 32'd0;
        registers[12] = 32'd0;
        registers[13] = 32'd0;
        registers[14] = 32'd0;
        registers[15] = 32'd0;
        registers[16] = 32'd0;
        registers[17] = 32'd0;
        registers[18] = 32'd0;
        registers[19] = 32'd0;
        registers[20] = 32'd0;
        registers[21] = 32'd0;
        registers[22] = 32'd0;
        registers[23] = 32'd0;
        registers[24] = 32'd0;
        registers[25] = 32'd0;
        registers[26] = 32'd0;
        registers[27] = 32'd0;
        registers[28] = 32'd0;
        registers[29] = 32'd0;
        registers[30] = 32'd0;
        registers[31] = 32'd0;
    end

    assign read_data1 = (read_addr1 == 0) ? 32'd0 : registers[read_addr1];
    assign read_data2 = (read_addr2 == 0) ? 32'd0 : registers[read_addr2];

    always @(posedge clk) begin
        if (write_enable && (write_addr != 0))
            registers[write_addr] <= write_data;

        registers[0] <= 32'd0;
    end
endmodule
