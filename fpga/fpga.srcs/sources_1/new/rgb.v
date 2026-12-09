`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/08/2026 05:07:46 PM
// Design Name: 
// Module Name: rgb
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


module rgb(
        input             clk,
        input             reset_n,
        output wire [2:0] rgb_led
    );
    
    reg [17:0] fade_timer;
    reg [7:0]  blend;
    reg [1:0]  segment;
    reg [7:0]  duty_r, duty_g, duty_b;
    reg [7:0]  value_r, value_g, value_b;
    
    // sequencial logic for rgb init and increment
    always @(posedge clk or negedge reset_n)
        if (!reset_n)
        begin
            value_r <= 8'd0;
            value_g <= 8'd85;
            value_b <= 8'd170;
        end
        else begin
            value_r <= value_r + 8'd1;
            value_g <= value_g + 8'd1;
            value_b <= value_b + 8'd1;
        end
    
    // sequencial logic for duty cycles
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n)
        begin
            fade_timer <= 18'd0;
            blend      <= 8'd0;
            segment    <= 2'd0;
        end
        else if (fade_timer == 18'd249_999)
        begin
            fade_timer <= 18'd0;
    
            if (blend == 8'd255)
            begin
                blend   <= 8'd0;
                segment <= (segment == 2'd2) ? 2'd0 : segment + 2'd1;
            end
            else
            begin
                blend <= blend + 8'd1;
            end
        end
        else
        begin
            fade_timer <= fade_timer + 18'd1;
        end
    end
    
    always @(*)
    begin
        case (segment)
            2'd0:    {duty_r, duty_g, duty_b} = {8'd255 - blend, blend, 8'd0};
            2'd1:    {duty_r, duty_g, duty_b} = {8'd0, 8'd255 - blend, blend};
            2'd2:    {duty_r, duty_g, duty_b} = {blend, 8'd0, 8'd255 - blend};
            default: {duty_r, duty_g, duty_b} = 24'd0;
        endcase
    end
    
    assign rgb_led[2] = reset_n && ((duty_r == 8'd255) || (value_r < duty_r));
    assign rgb_led[1] = reset_n && ((duty_g == 8'd255) || (value_g < duty_g));
    assign rgb_led[0] = reset_n && ((duty_b == 8'd255) || (value_b < duty_b));
    
endmodule
