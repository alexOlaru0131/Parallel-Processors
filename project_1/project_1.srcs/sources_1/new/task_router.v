`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/06/2026 04:54:55 PM
// Design Name: 
// Module Name: task_router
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


module task_router(
    input clk,
    input rst,

    input task_valid,
    input task_last,
    input [7:0] task_data,
    output task_ready,
    
    input [2:0] worker_select,
    input [2:0] worker_ready,
    output [2:0] worker_valid,
    output [7:0] data,
    output task_done,
    
    output [2:0] task_led
    );
    
    reg [2:0] current_worker;
    wire [2:0] active_worker;
    
    assign active_worker = (current_worker == 3'd0) ? worker_select : current_worker; 
    
    always @(posedge clk, negedge rst)
    begin
        if (~rst) begin
            current_worker <= 3'd0;
        end
        else if (task_done) current_worker <= 3'd0;
        else if (task_valid && task_ready && current_worker == 3'd0) current_worker <= active_worker;
    end
    
    assign worker_valid = active_worker & {3{task_valid}};
    assign task_ready = |(active_worker & worker_ready);
    assign data = task_data;
    assign task_done = task_valid && task_ready && task_last;
    assign task_led = current_worker;
    
endmodule
