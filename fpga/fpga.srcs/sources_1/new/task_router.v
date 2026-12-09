`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/08/2026 05:07:46 PM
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
    input             clk,
    input             reset_n,

    input             task_valid,
    input             task_last,
    input       [7:0] task_data,
    output            task_ready,
    output            task_done,
    
    input       [2:0] worker_select,
    input       [2:0] worker_ready,
    output      [2:0] worker_valid,
    output      [7:0] data,
    output wire [2:0] last_worker_accepted
    );
    
    reg  [2:0]  current_workers;
    wire [2:0]  active_workers;
    reg  [1:0]  state;
    wire [1:0]  next_state;
    localparam  IDLE = 0,
                RUNNING = 1;
    
    assign next_state[IDLE]    = (state[IDLE] & ~(task_valid & task_ready & ~task_last)) | (state[RUNNING] & task_done);
    assign next_state[RUNNING] = (state[IDLE] & task_valid & task_ready & ~task_last) | (state[RUNNING] & ~task_done);
    assign active_workers      = (state[IDLE]) ? worker_select : current_workers;
    
    always @(posedge clk, negedge reset_n)
    begin
        if (~reset_n)
        begin
            state <= 2'b01;
        end
        else begin
            state <= next_state;
        end
    end
    
    always @(posedge clk, negedge reset_n)
    begin
        if (~reset_n)
        begin
            current_workers <= 3'd0;
        end
        // if task is done, no more workers
        else if (task_done)
        begin 
            current_workers <= 3'd0;
        end
        // if there is a task and no one is working, start the workers
        else if (task_valid && task_ready && state[IDLE])
        begin 
            current_workers <= active_workers;
        end
    end
    
    // enable the active workers only when the task is valid
    assign worker_valid = active_workers & {3{task_valid}};
    
    // task ready only if there is at least one worker ready
    assign task_ready = |(active_workers & worker_ready);
    
    assign data = task_data;
    
    // the task is done only after it is valid, ready and has sent the last byte
    assign task_done = task_valid && task_ready && task_last;
    
    assign last_worker_accepted = task_done ? active_workers : 3'b000;
    
endmodule
