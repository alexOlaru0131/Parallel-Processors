`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/06/2026 04:54:55 PM
// Design Name: 
// Module Name: spi_master
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module spi_master #(
    parameter integer HALF_PERIOD_CLKS = 8
)(
    input  wire clk,
    input  wire rst,

    input  wire [7:0] data,
    input  wire valid,
    input  wire last,
    output wire ready,

    output reg sclk,
    output wire mosi,
    input  wire miso,
    output reg cs,
    output reg [7:0] mi_data,
    output reg mi_valid,
    output reg mi_last,
    input wire mi_ready
);

    localparam integer DIV_WIDTH = (HALF_PERIOD_CLKS > 1) ? $clog2(HALF_PERIOD_CLKS) : 1;

    reg [DIV_WIDTH-1:0] div_count;
    reg [7:0] shift_reg, mi_reg;
    reg [2:0] bit_index;
    reg busy, byte_last;

    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            sclk <= 1'b0;
            cs <= 1'b1;
            busy <= 1'b0;
            div_count <= 0;
            bit_index <= 3'd0;
            shift_reg <= 8'd0;
            mi_reg  <= 8'd0;
            mi_data   <= 8'd0;
            mi_valid  <= 1'b0;
            byte_last <= 1'b0;
            mi_last   <= 1'b0;

        end else begin
            if (mi_valid && mi_ready) begin
                    mi_valid <= 1'b0;
                    mi_last  <= 1'b0;
            end
    
            if (~busy) begin
                if (valid && ready) begin
                    shift_reg <= data;
                    bit_index <= 3'd7;
                    div_count <= 0;
                    byte_last <= last;
                    busy      <= 1'b1;
                    cs <= 1'd0;
                end
            end else if (div_count == HALF_PERIOD_CLKS - 1) begin
                div_count <= 0;
                sclk      <= ~sclk;
    
                if (!sclk) begin
                    mi_reg <= {mi_reg[6:0], miso};
                end else if (bit_index == 3'd0) begin
                    mi_data  <= mi_reg;
                    mi_last  <= byte_last;
                    mi_valid <= 1'b1;
                    busy     <= 1'b0;
                    if (byte_last) cs <= 1'b1;
                end else begin
                    shift_reg <= {shift_reg[6:0], 1'b0};
                    bit_index <= bit_index - 3'd1;
                end
            end else begin
                div_count <= div_count + 1'b1;
            end
        end
    end
    
    assign ready = rst && ~busy && (~mi_valid || mi_ready);
    assign mosi = shift_reg[7];

endmodule
