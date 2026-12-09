// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
// Date        : Tue Dec  8 23:12:01 2026
// Host        : fedora running 64-bit Fedora Linux 44 (Workstation Edition)
// Command     : write_verilog -force -mode funcsim
//               /home/alexolaru131/Parallel-Processors/fpga/fpga.gen/sources_1/bd/design_1/ip/design_1_task_router_0_0/design_1_task_router_0_0_sim_netlist.v
// Design      : design_1_task_router_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_task_router_0_0,task_router,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "task_router,Vivado 2025.2" *) 
(* NotValidForBitStream *)
module design_1_task_router_0_0
   (clk,
    reset_n,
    task_valid,
    task_last,
    task_data,
    task_ready,
    task_done,
    worker_select,
    worker_ready,
    worker_valid,
    data,
    last_worker_accepted);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0" *) input clk;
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

  wire clk;
  wire [2:0]last_worker_accepted;
  wire reset_n;
  wire [7:0]task_data;
  wire task_done;
  wire task_last;
  wire task_ready;
  wire task_valid;
  wire [2:0]worker_ready;
  wire [2:0]worker_select;
  wire [2:0]worker_valid;

  assign data[7:0] = task_data;
  design_1_task_router_0_0_task_router inst
       (.clk(clk),
        .last_worker_accepted(last_worker_accepted),
        .reset_n(reset_n),
        .task_done(task_done),
        .task_last(task_last),
        .task_ready(task_ready),
        .task_valid(task_valid),
        .worker_ready(worker_ready),
        .worker_select(worker_select),
        .worker_valid(worker_valid));
endmodule

(* ORIG_REF_NAME = "task_router" *) 
module design_1_task_router_0_0_task_router
   (last_worker_accepted,
    task_done,
    worker_valid,
    task_ready,
    clk,
    worker_select,
    task_last,
    task_valid,
    worker_ready,
    reset_n);
  output [2:0]last_worker_accepted;
  output task_done;
  output [2:0]worker_valid;
  output task_ready;
  input clk;
  input [2:0]worker_select;
  input task_last;
  input task_valid;
  input [2:0]worker_ready;
  input reset_n;

  wire [2:0]active_workers;
  wire clk;
  wire \current_workers[0]_i_1_n_0 ;
  wire \current_workers[1]_i_1_n_0 ;
  wire \current_workers[2]_i_1_n_0 ;
  wire \current_workers_reg_n_0_[0] ;
  wire \current_workers_reg_n_0_[1] ;
  wire \current_workers_reg_n_0_[2] ;
  wire [2:0]last_worker_accepted;
  wire [1:0]next_state;
  wire p_0_in1_in;
  wire p_8_in;
  wire reset_n;
  wire \state[1]_i_2_n_0 ;
  wire \state_reg_n_0_[0] ;
  wire task_done;
  wire task_last;
  wire task_ready;
  wire [2:2]task_ready0__2;
  wire task_valid;
  wire [2:0]worker_ready;
  wire [2:0]worker_select;
  wire [2:0]worker_valid;

  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h23FF2000)) 
    \current_workers[0]_i_1 
       (.I0(worker_select[0]),
        .I1(task_last),
        .I2(\state_reg_n_0_[0] ),
        .I3(p_8_in),
        .I4(\current_workers_reg_n_0_[0] ),
        .O(\current_workers[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h23FF2000)) 
    \current_workers[1]_i_1 
       (.I0(worker_select[1]),
        .I1(task_last),
        .I2(\state_reg_n_0_[0] ),
        .I3(p_8_in),
        .I4(\current_workers_reg_n_0_[1] ),
        .O(\current_workers[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h23FF2000)) 
    \current_workers[2]_i_1 
       (.I0(worker_select[2]),
        .I1(task_last),
        .I2(\state_reg_n_0_[0] ),
        .I3(p_8_in),
        .I4(\current_workers_reg_n_0_[2] ),
        .O(\current_workers[2]_i_1_n_0 ));
  FDCE \current_workers_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\state[1]_i_2_n_0 ),
        .D(\current_workers[0]_i_1_n_0 ),
        .Q(\current_workers_reg_n_0_[0] ));
  FDCE \current_workers_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\state[1]_i_2_n_0 ),
        .D(\current_workers[1]_i_1_n_0 ),
        .Q(\current_workers_reg_n_0_[1] ));
  FDCE \current_workers_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\state[1]_i_2_n_0 ),
        .D(\current_workers[2]_i_1_n_0 ),
        .Q(\current_workers_reg_n_0_[2] ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h88800080)) 
    \last_worker_accepted[0]_INST_0 
       (.I0(p_8_in),
        .I1(task_last),
        .I2(\current_workers_reg_n_0_[0] ),
        .I3(\state_reg_n_0_[0] ),
        .I4(worker_select[0]),
        .O(last_worker_accepted[0]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h88800080)) 
    \last_worker_accepted[1]_INST_0 
       (.I0(p_8_in),
        .I1(task_last),
        .I2(\current_workers_reg_n_0_[1] ),
        .I3(\state_reg_n_0_[0] ),
        .I4(worker_select[1]),
        .O(last_worker_accepted[1]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h88800080)) 
    \last_worker_accepted[2]_INST_0 
       (.I0(p_8_in),
        .I1(task_last),
        .I2(\current_workers_reg_n_0_[2] ),
        .I3(\state_reg_n_0_[0] ),
        .I4(worker_select[2]),
        .O(last_worker_accepted[2]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'hE0AA)) 
    \state[0]_i_1 
       (.I0(\state_reg_n_0_[0] ),
        .I1(p_0_in1_in),
        .I2(task_last),
        .I3(p_8_in),
        .O(next_state[0]));
  LUT4 #(
    .INIT(16'h3F20)) 
    \state[1]_i_1 
       (.I0(\state_reg_n_0_[0] ),
        .I1(task_last),
        .I2(p_8_in),
        .I3(p_0_in1_in),
        .O(next_state[1]));
  LUT1 #(
    .INIT(2'h1)) 
    \state[1]_i_2 
       (.I0(reset_n),
        .O(\state[1]_i_2_n_0 ));
  FDPE \state_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(next_state[0]),
        .PRE(\state[1]_i_2_n_0 ),
        .Q(\state_reg_n_0_[0] ));
  FDCE \state_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\state[1]_i_2_n_0 ),
        .D(next_state[1]),
        .Q(p_0_in1_in));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h8)) 
    task_done_INST_0
       (.I0(task_last),
        .I1(p_8_in),
        .O(task_done));
  LUT6 #(
    .INIT(64'hAAAAAA80AA80AA80)) 
    task_done_INST_0_i_1
       (.I0(task_valid),
        .I1(worker_ready[1]),
        .I2(active_workers[1]),
        .I3(task_ready0__2),
        .I4(active_workers[0]),
        .I5(worker_ready[0]),
        .O(p_8_in));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'hE200)) 
    task_done_INST_0_i_2
       (.I0(\current_workers_reg_n_0_[2] ),
        .I1(\state_reg_n_0_[0] ),
        .I2(worker_select[2]),
        .I3(worker_ready[2]),
        .O(task_ready0__2));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    task_ready_INST_0
       (.I0(worker_ready[0]),
        .I1(active_workers[0]),
        .I2(active_workers[2]),
        .I3(worker_ready[2]),
        .I4(active_workers[1]),
        .I5(worker_ready[1]),
        .O(task_ready));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    task_ready_INST_0_i_1
       (.I0(worker_select[0]),
        .I1(\state_reg_n_0_[0] ),
        .I2(\current_workers_reg_n_0_[0] ),
        .O(active_workers[0]));
  LUT3 #(
    .INIT(8'hB8)) 
    task_ready_INST_0_i_2
       (.I0(worker_select[2]),
        .I1(\state_reg_n_0_[0] ),
        .I2(\current_workers_reg_n_0_[2] ),
        .O(active_workers[2]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    task_ready_INST_0_i_3
       (.I0(worker_select[1]),
        .I1(\state_reg_n_0_[0] ),
        .I2(\current_workers_reg_n_0_[1] ),
        .O(active_workers[1]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'hE200)) 
    \worker_valid[0]_INST_0 
       (.I0(\current_workers_reg_n_0_[0] ),
        .I1(\state_reg_n_0_[0] ),
        .I2(worker_select[0]),
        .I3(task_valid),
        .O(worker_valid[0]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'hE200)) 
    \worker_valid[1]_INST_0 
       (.I0(\current_workers_reg_n_0_[1] ),
        .I1(\state_reg_n_0_[0] ),
        .I2(worker_select[1]),
        .I3(task_valid),
        .O(worker_valid[1]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'hE200)) 
    \worker_valid[2]_INST_0 
       (.I0(\current_workers_reg_n_0_[2] ),
        .I1(\state_reg_n_0_[0] ),
        .I2(worker_select[2]),
        .I3(task_valid),
        .O(worker_valid[2]));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
