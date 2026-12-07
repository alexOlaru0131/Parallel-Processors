`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/06/2026 04:54:55 PM
// Design Name: 
// Module Name: scheduler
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


module scheduler(
    input wire [2:0] worker_ready,
    output reg [2:0] worker_select
    );
    
    always @(*) begin
        if (worker_ready[0]) worker_select = 3'b001;
        else if (worker_ready[1]) worker_select = 3'b010;
        else if (worker_ready[2]) worker_select = 3'b100;
        else worker_select = 3'b000;
    end
    
endmodule
