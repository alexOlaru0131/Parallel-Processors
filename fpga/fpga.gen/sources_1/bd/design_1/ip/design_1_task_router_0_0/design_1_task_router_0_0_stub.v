// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
// Date        : Tue Dec  8 23:12:01 2026
// Host        : fedora running 64-bit Fedora Linux 44 (Workstation Edition)
// Command     : write_verilog -force -mode synth_stub
//               /home/alexolaru131/Parallel-Processors/fpga/fpga.gen/sources_1/bd/design_1/ip/design_1_task_router_0_0/design_1_task_router_0_0_stub.v
// Design      : design_1_task_router_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "design_1_task_router_0_0,task_router,{}" *) (* CORE_GENERATION_INFO = "design_1_task_router_0_0,task_router,{x_ipProduct=Vivado 2025.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=task_router,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) 
(* IP_DEFINITION_SOURCE = "module_ref" *) (* X_CORE_INFO = "task_router,Vivado 2025.2" *) 
module design_1_task_router_0_0(clk, reset_n, task_valid, task_last, task_data, 
  task_ready, task_done, worker_select, worker_ready, worker_valid, data, last_worker_accepted)
/* synthesis syn_black_box black_box_pad_pin="reset_n,task_valid,task_last,task_data[7:0],task_ready,task_done,worker_select[2:0],worker_ready[2:0],worker_valid[2:0],data[7:0],last_worker_accepted[2:0]" */
/* synthesis syn_force_seq_prim="clk" */;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0" *) input clk /* synthesis syn_isclock = 1 */;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 reset_n RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME reset_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input reset_n;
  input task_valid;
  input task_last;
  input [7:0]task_data;
  output task_ready;
  output task_done;
  input [2:0]worker_select;
  input [2:0]worker_ready;
  output [2:0]worker_valid;
  output [7:0]data;
  output [2:0]last_worker_accepted;
endmodule
