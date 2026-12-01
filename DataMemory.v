// Data Memory
module DataMemory(
    input clk,
    input mem_write,
    input [31:0] address,
    input [31:0] write_data,
    input [2:0] funct3,
    output reg [31:0] read_data
);
    reg [7:0] bytes [0:4095];

    wire [11:0] byte_address = address[11:0];

    always @(*) begin
        case (funct3)

            3'b000:
                read_data = {{24{bytes[byte_address][7]}},
                              bytes[byte_address]};

            3'b001:
                read_data = {{16{bytes[byte_address + 12'd1][7]}},
                              bytes[byte_address + 12'd1],
                              bytes[byte_address]};

            3'b010:
                read_data = {bytes[byte_address + 12'd3],
                              bytes[byte_address + 12'd2],
                              bytes[byte_address + 12'd1],
                              bytes[byte_address]};

            3'b100:
                read_data = {24'd0, bytes[byte_address]};

            3'b101:
                read_data = {16'd0,
                              bytes[byte_address + 12'd1],
                              bytes[byte_address]};

            default:
                read_data = 32'd0;

        endcase
    end

    always @(posedge clk) begin
        if (mem_write) begin

            case (funct3)

                3'b000: begin
                    bytes[byte_address] <= write_data[7:0];
                end

                3'b001: begin
                    bytes[byte_address] <= write_data[7:0];
                    bytes[byte_address + 12'd1] <= write_data[15:8];
                end

                3'b010: begin
                    bytes[byte_address] <= write_data[7:0];
                    bytes[byte_address + 12'd1] <= write_data[15:8];
                    bytes[byte_address + 12'd2] <= write_data[23:16];
                    bytes[byte_address + 12'd3] <= write_data[31:24];
                end

                default: begin
                end

            endcase
        end
    end
endmodule
