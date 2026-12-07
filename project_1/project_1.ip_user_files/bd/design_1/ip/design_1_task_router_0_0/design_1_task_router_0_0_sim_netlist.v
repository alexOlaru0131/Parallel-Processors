// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
// Date        : Sun Dec  6 21:34:12 2026
// Host        : fedora running 64-bit Fedora Linux 44 (Workstation Edition)
// Command     : write_verilog -force -mode funcsim
//               /home/alexolaru131/project_1/project_1.gen/sources_1/bd/design_1/ip/design_1_task_router_0_0/design_1_task_router_0_0_sim_netlist.v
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
    rst,
    task_valid,
    task_last,
    task_data,
    task_ready,
    worker_select,
    worker_ready,
    worker_valid,
    data,
    task_done,
    task_led);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_1_FCLK_CLK0, INSERT_VIP 0" *) input clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 rst RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rst, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input rst;
  input task_valid;
  input task_last;
  input [7:0]task_data;
  output task_ready;
  input [2:0]worker_select;
  input [2:0]worker_ready;
  output [2:0]worker_valid;
  output [7:0]data;
  output task_done;
  output [2:0]task_led;

  wire clk;
  wire rst;
  wire [7:0]task_data;
  wire task_done;
  wire task_last;
  wire [2:0]task_led;
  wire task_ready;
  wire task_valid;
  wire [2:0]worker_ready;
  wire [2:0]worker_select;
  wire [2:0]worker_valid;

  assign data[7:0] = task_data;
  design_1_task_router_0_0_task_router inst
       (.clk(clk),
        .rst(rst),
        .task_done(task_done),
        .task_last(task_last),
        .task_led(task_led),
        .task_ready(task_ready),
        .task_valid(task_valid),
        .worker_ready(worker_ready),
        .worker_select(worker_select),
        .worker_valid(worker_valid));
endmodule

(* ORIG_REF_NAME = "task_router" *) 
module design_1_task_router_0_0_task_router
   (task_led,
    task_done,
    task_ready,
    worker_valid,
    task_last,
    worker_ready,
    clk,
    rst,
    task_valid,
    worker_select);
  output [2:0]task_led;
  output task_done;
  output task_ready;
  output [2:0]worker_valid;
  input task_last;
  input [2:0]worker_ready;
  input clk;
  input rst;
  input task_valid;
  input [2:0]worker_select;

  wire clk;
  wire [2:0]current_worker;
  wire current_worker1;
  wire \current_worker[0]_i_1_n_0 ;
  wire \current_worker[1]_i_1_n_0 ;
  wire \current_worker[2]_i_1_n_0 ;
  wire \current_worker[2]_i_2_n_0 ;
  wire \current_worker[2]_i_3_n_0 ;
  wire rst;
  wire task_done;
  wire task_last;
  wire [2:0]task_led;
  wire task_ready;
  wire [2:0]task_ready0__2;
  wire task_valid;
  wire [2:0]worker_ready;
  wire [2:0]worker_select;
  wire [2:0]worker_valid;

  LUT5 #(
    .INIT(32'h55005700)) 
    \current_worker[0]_i_1 
       (.I0(task_last),
        .I1(task_ready0__2[1]),
        .I2(task_ready0__2[2]),
        .I3(task_led[0]),
        .I4(worker_ready[0]),
        .O(\current_worker[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h50505070)) 
    \current_worker[1]_i_1 
       (.I0(task_last),
        .I1(worker_ready[1]),
        .I2(task_led[1]),
        .I3(task_ready0__2[2]),
        .I4(task_ready0__2[0]),
        .O(\current_worker[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hE0E0E0E0E0E0E000)) 
    \current_worker[2]_i_1 
       (.I0(task_last),
        .I1(current_worker1),
        .I2(task_valid),
        .I3(task_ready0__2[1]),
        .I4(task_ready0__2[2]),
        .I5(task_ready0__2[0]),
        .O(\current_worker[2]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h55005700)) 
    \current_worker[2]_i_2 
       (.I0(task_last),
        .I1(task_ready0__2[1]),
        .I2(worker_ready[2]),
        .I3(task_led[2]),
        .I4(task_ready0__2[0]),
        .O(\current_worker[2]_i_2_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \current_worker[2]_i_3 
       (.I0(rst),
        .O(\current_worker[2]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'h01)) 
    \current_worker[2]_i_4 
       (.I0(current_worker[1]),
        .I1(current_worker[0]),
        .I2(current_worker[2]),
        .O(current_worker1));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hCCCE0000)) 
    \current_worker[2]_i_5 
       (.I0(worker_select[0]),
        .I1(current_worker[0]),
        .I2(current_worker[1]),
        .I3(current_worker[2]),
        .I4(worker_ready[0]),
        .O(task_ready0__2[0]));
  FDCE \current_worker_reg[0] 
       (.C(clk),
        .CE(\current_worker[2]_i_1_n_0 ),
        .CLR(\current_worker[2]_i_3_n_0 ),
        .D(\current_worker[0]_i_1_n_0 ),
        .Q(current_worker[0]));
  FDCE \current_worker_reg[1] 
       (.C(clk),
        .CE(\current_worker[2]_i_1_n_0 ),
        .CLR(\current_worker[2]_i_3_n_0 ),
        .D(\current_worker[1]_i_1_n_0 ),
        .Q(current_worker[1]));
  FDCE \current_worker_reg[2] 
       (.C(clk),
        .CE(\current_worker[2]_i_1_n_0 ),
        .CLR(\current_worker[2]_i_3_n_0 ),
        .D(\current_worker[2]_i_2_n_0 ),
        .Q(current_worker[2]));
  LUT6 #(
    .INIT(64'hFFF8000000000000)) 
    task_done_INST_0
       (.I0(worker_ready[0]),
        .I1(task_led[0]),
        .I2(task_ready0__2[2]),
        .I3(task_ready0__2[1]),
        .I4(task_valid),
        .I5(task_last),
        .O(task_done));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'hCDCC0000)) 
    task_done_INST_0_i_1
       (.I0(current_worker[1]),
        .I1(current_worker[2]),
        .I2(current_worker[0]),
        .I3(worker_select[2]),
        .I4(worker_ready[2]),
        .O(task_ready0__2[2]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hAABA0000)) 
    task_done_INST_0_i_2
       (.I0(current_worker[1]),
        .I1(current_worker[0]),
        .I2(worker_select[1]),
        .I3(current_worker[2]),
        .I4(worker_ready[1]),
        .O(task_ready0__2[1]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'hF1F0)) 
    \task_led[0]_INST_0 
       (.I0(current_worker[2]),
        .I1(current_worker[1]),
        .I2(current_worker[0]),
        .I3(worker_select[0]),
        .O(task_led[0]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'hFF04)) 
    \task_led[1]_INST_0 
       (.I0(current_worker[2]),
        .I1(worker_select[1]),
        .I2(current_worker[0]),
        .I3(current_worker[1]),
        .O(task_led[1]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'hF0F2)) 
    \task_led[2]_INST_0 
       (.I0(worker_select[2]),
        .I1(current_worker[0]),
        .I2(current_worker[2]),
        .I3(current_worker[1]),
        .O(task_led[2]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    task_ready_INST_0
       (.I0(worker_ready[0]),
        .I1(task_led[0]),
        .I2(task_led[2]),
        .I3(worker_ready[2]),
        .I4(task_led[1]),
        .I5(worker_ready[1]),
        .O(task_ready));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hCCCE0000)) 
    \worker_valid[0]_INST_0 
       (.I0(worker_select[0]),
        .I1(current_worker[0]),
        .I2(current_worker[1]),
        .I3(current_worker[2]),
        .I4(task_valid),
        .O(worker_valid[0]));
  LUT5 #(
    .INIT(32'hAABA0000)) 
    \worker_valid[1]_INST_0 
       (.I0(current_worker[1]),
        .I1(current_worker[0]),
        .I2(worker_select[1]),
        .I3(current_worker[2]),
        .I4(task_valid),
        .O(worker_valid[1]));
  LUT5 #(
    .INIT(32'hCDCC0000)) 
    \worker_valid[2]_INST_0 
       (.I0(current_worker[1]),
        .I1(current_worker[2]),
        .I2(current_worker[0]),
        .I3(worker_select[2]),
        .I4(task_valid),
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
