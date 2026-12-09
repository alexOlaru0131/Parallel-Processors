`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/08/2026 05:07:01 PM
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
    // sclk = clk / (2 * HALF_PERIOD_CLKS)
    // in this case 7.8125 MHz
    parameter integer HALF_PERIOD_CLKS = 8
)(
    input  wire       clk,
    input  wire       reset_n,

    input  wire [7:0] data,
    input  wire       valid,
    input  wire       last,
    output wire       ready,

    output wire       sclk,
    output wire       mosi,
    input  wire       miso,
    output reg        cs_n,
    
    output reg  [7:0] mi_data,
    output reg        mi_valid,
    output reg        mi_last,
    input  wire       mi_ready
);

    localparam integer DIV_WIDTH = (HALF_PERIOD_CLKS > 1) ? $clog2(HALF_PERIOD_CLKS) : 1;

    reg  [DIV_WIDTH-1:0] div_count;
    reg  [7:0]           shift_reg, mi_reg;
    reg  [2:0]           bit_index, state;
    reg                  byte_last;
    wire [2:0]           next_state;
    localparam           IDLE = 0,
                         SCLK_LOW = 1,
                         SCLK_HIGH = 2;
    
    assign next_state[IDLE]     = (state[IDLE] & ~(valid & ready)) |
                                  (state[SCLK_HIGH] & (div_count == HALF_PERIOD_CLKS - 1) & (bit_index == 3'd0));
    assign next_state[SCLK_LOW] = (state[IDLE] & valid & ready) |
                                  (state[SCLK_LOW] & ~(div_count == HALF_PERIOD_CLKS - 1)) |
                                  (state[SCLK_HIGH] & (div_count == HALF_PERIOD_CLKS - 1) & ~(bit_index == 3'd0));
    assign next_state[SCLK_HIGH] = (state[SCLK_LOW] & (div_count == HALF_PERIOD_CLKS - 1)) |
                                  (state[SCLK_HIGH] & ~(div_count == HALF_PERIOD_CLKS - 1));
                                   
    
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            state <= 3'b001;
        end
        else begin
            state <= next_state;   
        end
    end

    always @(posedge clk or negedge reset_n)
    begin
        if (!reset_n)
        begin
            cs_n      <= 1'b1;
            div_count <= 0;
            bit_index <= 3'd0;
            shift_reg <= 8'd0;
            mi_reg    <= 8'd0;
            mi_data   <= 8'd0;
            mi_valid  <= 1'b0;
            byte_last <= 1'b0;
            mi_last   <= 1'b0;
        end
        else begin
            if (mi_valid && mi_ready)
            begin
                mi_valid <= 1'b0;
                mi_last  <= 1'b0;
            end
    
            if (state[IDLE])
            begin
                if (valid && ready)
                begin
                    shift_reg <= data;
                    bit_index <= 3'd7;
                    div_count <= 0;
                    byte_last <= last;
                    cs_n      <= 1'd0;
                end
            end
            else if (div_count == HALF_PERIOD_CLKS - 1)
            begin
                div_count <= 0;
    
                if (state[SCLK_LOW])
                begin
                    mi_reg <= {mi_reg[6:0], miso};
                end
                else if (bit_index == 3'd0)
                begin
                    mi_data  <= mi_reg;
                    mi_last  <= byte_last;
                    mi_valid <= 1'b1;
                    
                    if (byte_last) cs_n <= 1'b1;
                end
                else begin
                    shift_reg <= {shift_reg[6:0], 1'b0};
                    bit_index <= bit_index - 3'd1;
                end
            end
            else begin
                div_count <= div_count + 1'b1;
            end
        end
    end
    
    assign ready = reset_n && state[IDLE] && (~mi_valid || mi_ready);
    assign mosi  = shift_reg[7];
    assign sclk = state[SCLK_HIGH];

endmodule