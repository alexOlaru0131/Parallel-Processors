`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/08/2026 05:07:46 PM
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
    input             clk,
    input             reset_n,

    input  wire [2:0] worker_ready,
    output reg  [2:0] worker_select,
    input  wire [2:0] last_worker_accepted,
    output wire [2:0] worker_ready_status
    );
    
    // selects the first worker that is idle
    // maybe update for a better one
    reg  [1:0] state;
    reg  [2:0] ready, sync_ready;
    wire [1:0] next_state;
    reg  [2:0] reserved;
    wire [2:0] available;

    localparam  IDLE = 0,
                RUNNING = 1;
    
    assign next_state[IDLE]    = ~(|(available));
    assign next_state[RUNNING] =  (|(available));
    
    assign available = sync_ready & ~reserved;
    
    always @(posedge clk, negedge reset_n)
    begin
        if (~reset_n)
        begin
            ready      <= 3'b000;
            sync_ready <= 3'b000;
            state      <= 2'b01;
            reserved   <= 3'b000;
        end
        else begin
            state      <= next_state;
            ready      <= worker_ready;
            sync_ready <= ready;
            reserved   <= (reserved & sync_ready) | last_worker_accepted;
        end
    end

    always @(*)
    begin
        worker_select = 3'b000;
    
        if (state[RUNNING]) begin
            if      (available[0]) worker_select = 3'b001;
            else if (available[1]) worker_select = 3'b010;
            else if (available[2]) worker_select = 3'b100;
        end
    end
    
    assign worker_ready_status = sync_ready;
    
endmodule