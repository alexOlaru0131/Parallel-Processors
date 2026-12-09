// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
// Date        : Tue Dec  8 23:12:01 2026
// Host        : fedora running 64-bit Fedora Linux 44 (Workstation Edition)
// Command     : write_verilog -force -mode funcsim
//               /home/alexolaru131/Parallel-Processors/fpga/fpga.gen/sources_1/bd/design_1/ip/design_1_scheduler_0_0/design_1_scheduler_0_0_sim_netlist.v
// Design      : design_1_scheduler_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_scheduler_0_0,scheduler,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "scheduler,Vivado 2025.2" *) 
(* NotValidForBitStream *)
module design_1_scheduler_0_0
   (clk,
    reset_n,
    worker_ready,
    worker_select,
    last_worker_accepted,
    worker_ready_status);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0" *) input clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 reset_n RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME reset_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input reset_n;
  input [2:0]worker_ready;
  output [2:0]worker_select;
  input [2:0]last_worker_accepted;
  output [2:0]worker_ready_status;

  wire clk;
  wire [2:0]last_worker_accepted;
  wire reset_n;
  wire [2:0]worker_ready;
  wire [2:0]worker_ready_status;
  wire [2:0]worker_select;

  design_1_scheduler_0_0_scheduler inst
       (.Q(worker_ready_status),
        .clk(clk),
        .last_worker_accepted(last_worker_accepted),
        .reset_n(reset_n),
        .worker_ready(worker_ready),
        .worker_select(worker_select));
endmodule

(* ORIG_REF_NAME = "scheduler" *) 
module design_1_scheduler_0_0_scheduler
   (worker_select,
    Q,
    worker_ready,
    clk,
    last_worker_accepted,
    reset_n);
  output [2:0]worker_select;
  output [2:0]Q;
  input [2:0]worker_ready;
  input clk;
  input [2:0]last_worker_accepted;
  input reset_n;

  wire [2:0]Q;
  wire [0:0]available__2;
  wire clk;
  wire [2:0]last_worker_accepted;
  wire next_state0;
  wire [2:0]ready;
  wire [2:0]reserved;
  wire \reserved[0]_i_1_n_0 ;
  wire \reserved[1]_i_1_n_0 ;
  wire \reserved[2]_i_1_n_0 ;
  wire reset_n;
  wire [1:1]state;
  wire \sync_ready[2]_i_1_n_0 ;
  wire [2:0]worker_ready;
  wire [2:0]worker_select;

  FDCE \ready_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_ready[2]_i_1_n_0 ),
        .D(worker_ready[0]),
        .Q(ready[0]));
  FDCE \ready_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_ready[2]_i_1_n_0 ),
        .D(worker_ready[1]),
        .Q(ready[1]));
  FDCE \ready_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_ready[2]_i_1_n_0 ),
        .D(worker_ready[2]),
        .Q(ready[2]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'hF8)) 
    \reserved[0]_i_1 
       (.I0(Q[0]),
        .I1(reserved[0]),
        .I2(last_worker_accepted[0]),
        .O(\reserved[0]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hF8)) 
    \reserved[1]_i_1 
       (.I0(Q[1]),
        .I1(reserved[1]),
        .I2(last_worker_accepted[1]),
        .O(\reserved[1]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hF8)) 
    \reserved[2]_i_1 
       (.I0(Q[2]),
        .I1(reserved[2]),
        .I2(last_worker_accepted[2]),
        .O(\reserved[2]_i_1_n_0 ));
  FDCE \reserved_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_ready[2]_i_1_n_0 ),
        .D(\reserved[0]_i_1_n_0 ),
        .Q(reserved[0]));
  FDCE \reserved_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_ready[2]_i_1_n_0 ),
        .D(\reserved[1]_i_1_n_0 ),
        .Q(reserved[1]));
  FDCE \reserved_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_ready[2]_i_1_n_0 ),
        .D(\reserved[2]_i_1_n_0 ),
        .Q(reserved[2]));
  LUT6 #(
    .INIT(64'h44F444F4FFFF44F4)) 
    \state[1]_i_1 
       (.I0(reserved[0]),
        .I1(Q[0]),
        .I2(Q[2]),
        .I3(reserved[2]),
        .I4(Q[1]),
        .I5(reserved[1]),
        .O(next_state0));
  FDCE \state_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_ready[2]_i_1_n_0 ),
        .D(next_state0),
        .Q(state));
  LUT1 #(
    .INIT(2'h1)) 
    \sync_ready[2]_i_1 
       (.I0(reset_n),
        .O(\sync_ready[2]_i_1_n_0 ));
  FDCE \sync_ready_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_ready[2]_i_1_n_0 ),
        .D(ready[0]),
        .Q(Q[0]));
  FDCE \sync_ready_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_ready[2]_i_1_n_0 ),
        .D(ready[1]),
        .Q(Q[1]));
  FDCE \sync_ready_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_ready[2]_i_1_n_0 ),
        .D(ready[2]),
        .Q(Q[2]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \worker_select[0]_INST_0 
       (.I0(state),
        .I1(reserved[0]),
        .I2(Q[0]),
        .O(worker_select[0]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h0000A200)) 
    \worker_select[1]_INST_0 
       (.I0(state),
        .I1(Q[0]),
        .I2(reserved[0]),
        .I3(Q[1]),
        .I4(reserved[1]),
        .O(worker_select[1]));
  LUT6 #(
    .INIT(64'h00000000008A0000)) 
    \worker_select[2]_INST_0 
       (.I0(state),
        .I1(reserved[1]),
        .I2(Q[1]),
        .I3(available__2),
        .I4(Q[2]),
        .I5(reserved[2]),
        .O(worker_select[2]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \worker_select[2]_INST_0_i_1 
       (.I0(Q[0]),
        .I1(reserved[0]),
        .O(available__2));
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
