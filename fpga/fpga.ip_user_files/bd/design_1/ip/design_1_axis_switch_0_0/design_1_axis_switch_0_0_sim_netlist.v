// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
// Date        : Tue Dec  8 18:17:25 2026
// Host        : fedora running 64-bit Fedora Linux 44 (Workstation Edition)
// Command     : write_verilog -force -mode funcsim
//               /home/alexolaru131/Parallel-Processors/fpga/fpga.gen/sources_1/bd/design_1/ip/design_1_axis_switch_0_0/design_1_axis_switch_0_0_sim_netlist.v
// Design      : design_1_axis_switch_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_axis_switch_0_0,axis_switch_v1_1_35_axis_switch,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* X_CORE_INFO = "axis_switch_v1_1_35_axis_switch,Vivado 2025.2" *) 
(* NotValidForBitStream *)
module design_1_axis_switch_0_0
   (aclk,
    aresetn,
    s_axis_tvalid,
    s_axis_tready,
    s_axis_tdata,
    s_axis_tlast,
    m_axis_tvalid,
    m_axis_tready,
    m_axis_tdata,
    m_axis_tlast,
    s_req_suppress,
    s_decode_err);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLKIF CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLKIF, ASSOCIATED_BUSIF M00_AXIS:M01_AXIS:M02_AXIS:M03_AXIS:M04_AXIS:M05_AXIS:M06_AXIS:M07_AXIS:M08_AXIS:M09_AXIS:M10_AXIS:M11_AXIS:M12_AXIS:M13_AXIS:M14_AXIS:M15_AXIS:S00_AXIS:S01_AXIS:S02_AXIS:S03_AXIS:S04_AXIS:S05_AXIS:S06_AXIS:S07_AXIS:S08_AXIS:S09_AXIS:S10_AXIS:S11_AXIS:S12_AXIS:S13_AXIS:S14_AXIS:S15_AXIS, ASSOCIATED_RESET aresetn, ASSOCIATED_CLKEN aclken, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0" *) input aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RSTIF RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RSTIF, POLARITY ACTIVE_LOW, INSERT_VIP 0, TYPE INTERCONNECT" *) input aresetn;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S00_AXIS TVALID [0:0] [0:0], xilinx.com:interface:axis:1.0 S01_AXIS TVALID [0:0] [1:1], xilinx.com:interface:axis:1.0 S02_AXIS TVALID [0:0] [2:2]" *) (* X_INTERFACE_MODE = "slave S00_AXIS, slave S01_AXIS, slave S02_AXIS" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_AXIS, TDATA_NUM_BYTES 1, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 125000000, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, LAYERED_METADATA undef, INSERT_VIP 0, XIL_INTERFACENAME S01_AXIS, TDATA_NUM_BYTES 1, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 125000000, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, LAYERED_METADATA undef, INSERT_VIP 0, XIL_INTERFACENAME S02_AXIS, TDATA_NUM_BYTES 1, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 125000000, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, LAYERED_METADATA undef, INSERT_VIP 0" *) input [2:0]s_axis_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S00_AXIS TREADY [0:0] [0:0], xilinx.com:interface:axis:1.0 S01_AXIS TREADY [0:0] [1:1], xilinx.com:interface:axis:1.0 S02_AXIS TREADY [0:0] [2:2]" *) output [2:0]s_axis_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S00_AXIS TDATA [7:0] [7:0], xilinx.com:interface:axis:1.0 S01_AXIS TDATA [7:0] [15:8], xilinx.com:interface:axis:1.0 S02_AXIS TDATA [7:0] [23:16]" *) input [23:0]s_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S00_AXIS TLAST [0:0] [0:0], xilinx.com:interface:axis:1.0 S01_AXIS TLAST [0:0] [1:1], xilinx.com:interface:axis:1.0 S02_AXIS TLAST [0:0] [2:2]" *) input [2:0]s_axis_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M00_AXIS TVALID" *) (* X_INTERFACE_MODE = "master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M00_AXIS, TDATA_NUM_BYTES 1, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 125000000, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, LAYERED_METADATA undef, INSERT_VIP 0" *) output [0:0]m_axis_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M00_AXIS TREADY" *) input [0:0]m_axis_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M00_AXIS TDATA" *) output [7:0]m_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M00_AXIS TLAST" *) output [0:0]m_axis_tlast;
  input [2:0]s_req_suppress;
  output [2:0]s_decode_err;

  wire \<const0> ;
  wire aclk;
  wire aresetn;
  wire [7:0]m_axis_tdata;
  wire [0:0]m_axis_tlast;
  wire [0:0]m_axis_tready;
  wire [0:0]m_axis_tvalid;
  wire [23:0]s_axis_tdata;
  wire [2:0]s_axis_tlast;
  wire [2:0]s_axis_tready;
  wire [2:0]s_axis_tvalid;
  wire [2:0]s_req_suppress;
  wire NLW_inst_s_axi_ctrl_arready_UNCONNECTED;
  wire NLW_inst_s_axi_ctrl_awready_UNCONNECTED;
  wire NLW_inst_s_axi_ctrl_bvalid_UNCONNECTED;
  wire NLW_inst_s_axi_ctrl_rvalid_UNCONNECTED;
  wire NLW_inst_s_axi_ctrl_wready_UNCONNECTED;
  wire [2:0]NLW_inst_arb_dest_UNCONNECTED;
  wire [0:0]NLW_inst_arb_done_UNCONNECTED;
  wire [2:0]NLW_inst_arb_id_UNCONNECTED;
  wire [2:0]NLW_inst_arb_last_UNCONNECTED;
  wire [2:0]NLW_inst_arb_req_UNCONNECTED;
  wire [2:0]NLW_inst_arb_user_UNCONNECTED;
  wire [0:0]NLW_inst_m_axis_tdest_UNCONNECTED;
  wire [0:0]NLW_inst_m_axis_tid_UNCONNECTED;
  wire [0:0]NLW_inst_m_axis_tkeep_UNCONNECTED;
  wire [0:0]NLW_inst_m_axis_tstrb_UNCONNECTED;
  wire [0:0]NLW_inst_m_axis_tuser_UNCONNECTED;
  wire [1:0]NLW_inst_s_axi_ctrl_bresp_UNCONNECTED;
  wire [31:0]NLW_inst_s_axi_ctrl_rdata_UNCONNECTED;
  wire [1:0]NLW_inst_s_axi_ctrl_rresp_UNCONNECTED;
  wire [2:0]NLW_inst_s_decode_err_UNCONNECTED;

  assign s_decode_err[2] = \<const0> ;
  assign s_decode_err[1] = \<const0> ;
  assign s_decode_err[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  (* C_ARB_ALGORITHM = "0" *) 
  (* C_ARB_ON_MAX_XFERS = "0" *) 
  (* C_ARB_ON_NUM_CYCLES = "0" *) 
  (* C_ARB_ON_TLAST = "1" *) 
  (* C_AXIS_SIGNAL_SET = "19" *) 
  (* C_AXIS_TDATA_WIDTH = "8" *) 
  (* C_AXIS_TDEST_WIDTH = "1" *) 
  (* C_AXIS_TID_WIDTH = "1" *) 
  (* C_AXIS_TUSER_WIDTH = "1" *) 
  (* C_COMMON_CLOCK = "0" *) 
  (* C_DECODER_REG = "0" *) 
  (* C_FAMILY = "zynq" *) 
  (* C_INCLUDE_ARBITER = "1" *) 
  (* C_LOG_SI_SLOTS = "2" *) 
  (* C_M_AXIS_BASETDEST_ARRAY = "1'b0" *) 
  (* C_M_AXIS_CONNECTIVITY_ARRAY = "3'b111" *) 
  (* C_M_AXIS_HIGHTDEST_ARRAY = "1'b0" *) 
  (* C_NUM_MI_SLOTS = "1" *) 
  (* C_NUM_SI_SLOTS = "3" *) 
  (* C_OUTPUT_REG = "0" *) 
  (* C_ROUTING_MODE = "0" *) 
  (* C_S_AXI_CTRL_ADDR_WIDTH = "7" *) 
  (* C_S_AXI_CTRL_DATA_WIDTH = "32" *) 
  (* DowngradeIPIdentifiedWarnings = "yes" *) 
  (* G_INDX_SS_TDATA = "1" *) 
  (* G_INDX_SS_TDEST = "6" *) 
  (* G_INDX_SS_TID = "5" *) 
  (* G_INDX_SS_TKEEP = "3" *) 
  (* G_INDX_SS_TLAST = "4" *) 
  (* G_INDX_SS_TREADY = "0" *) 
  (* G_INDX_SS_TSTRB = "2" *) 
  (* G_INDX_SS_TUSER = "7" *) 
  (* G_MASK_SS_TDATA = "2" *) 
  (* G_MASK_SS_TDEST = "64" *) 
  (* G_MASK_SS_TID = "32" *) 
  (* G_MASK_SS_TKEEP = "8" *) 
  (* G_MASK_SS_TLAST = "16" *) 
  (* G_MASK_SS_TREADY = "1" *) 
  (* G_MASK_SS_TSTRB = "4" *) 
  (* G_MASK_SS_TUSER = "128" *) 
  (* G_TASK_SEVERITY_ERR = "2" *) 
  (* G_TASK_SEVERITY_INFO = "0" *) 
  (* G_TASK_SEVERITY_WARNING = "1" *) 
  (* LP_CTRL_REG_WIDTH = "20" *) 
  (* LP_MERGEDOWN_MUX = "0" *) 
  (* LP_NUM_SYNCHRONIZER_STAGES = "4" *) 
  (* P_DECODER_CONNECTIVITY_ARRAY = "3'b111" *) 
  (* P_SINGLE_SLAVE_CONNECTIVITY_ARRAY = "1'b0" *) 
  (* P_TPAYLOAD_WIDTH = "9" *) 
  design_1_axis_switch_0_0_axis_switch_v1_1_35_axis_switch inst
       (.aclk(aclk),
        .aclken(1'b1),
        .arb_dest(NLW_inst_arb_dest_UNCONNECTED[2:0]),
        .arb_done(NLW_inst_arb_done_UNCONNECTED[0]),
        .arb_gnt({1'b0,1'b0,1'b0}),
        .arb_id(NLW_inst_arb_id_UNCONNECTED[2:0]),
        .arb_last(NLW_inst_arb_last_UNCONNECTED[2:0]),
        .arb_req(NLW_inst_arb_req_UNCONNECTED[2:0]),
        .arb_sel({1'b0,1'b0}),
        .arb_user(NLW_inst_arb_user_UNCONNECTED[2:0]),
        .aresetn(aresetn),
        .m_axis_tdata(m_axis_tdata),
        .m_axis_tdest(NLW_inst_m_axis_tdest_UNCONNECTED[0]),
        .m_axis_tid(NLW_inst_m_axis_tid_UNCONNECTED[0]),
        .m_axis_tkeep(NLW_inst_m_axis_tkeep_UNCONNECTED[0]),
        .m_axis_tlast(m_axis_tlast),
        .m_axis_tready(m_axis_tready),
        .m_axis_tstrb(NLW_inst_m_axis_tstrb_UNCONNECTED[0]),
        .m_axis_tuser(NLW_inst_m_axis_tuser_UNCONNECTED[0]),
        .m_axis_tvalid(m_axis_tvalid),
        .s_axi_ctrl_aclk(1'b0),
        .s_axi_ctrl_araddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_ctrl_aresetn(1'b0),
        .s_axi_ctrl_arready(NLW_inst_s_axi_ctrl_arready_UNCONNECTED),
        .s_axi_ctrl_arvalid(1'b0),
        .s_axi_ctrl_awaddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_ctrl_awready(NLW_inst_s_axi_ctrl_awready_UNCONNECTED),
        .s_axi_ctrl_awvalid(1'b0),
        .s_axi_ctrl_bready(1'b0),
        .s_axi_ctrl_bresp(NLW_inst_s_axi_ctrl_bresp_UNCONNECTED[1:0]),
        .s_axi_ctrl_bvalid(NLW_inst_s_axi_ctrl_bvalid_UNCONNECTED),
        .s_axi_ctrl_rdata(NLW_inst_s_axi_ctrl_rdata_UNCONNECTED[31:0]),
        .s_axi_ctrl_rready(1'b0),
        .s_axi_ctrl_rresp(NLW_inst_s_axi_ctrl_rresp_UNCONNECTED[1:0]),
        .s_axi_ctrl_rvalid(NLW_inst_s_axi_ctrl_rvalid_UNCONNECTED),
        .s_axi_ctrl_wdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_ctrl_wready(NLW_inst_s_axi_ctrl_wready_UNCONNECTED),
        .s_axi_ctrl_wvalid(1'b0),
        .s_axis_tdata(s_axis_tdata),
        .s_axis_tdest({1'b0,1'b0,1'b0}),
        .s_axis_tid({1'b0,1'b0,1'b0}),
        .s_axis_tkeep({1'b1,1'b1,1'b1}),
        .s_axis_tlast(s_axis_tlast),
        .s_axis_tready(s_axis_tready),
        .s_axis_tstrb({1'b1,1'b1,1'b1}),
        .s_axis_tuser({1'b0,1'b0,1'b0}),
        .s_axis_tvalid(s_axis_tvalid),
        .s_decode_err(NLW_inst_s_decode_err_UNCONNECTED[2:0]),
        .s_req_suppress(s_req_suppress));
endmodule

(* ORIG_REF_NAME = "axis_switch_v1_1_35_arb_rr" *) 
module design_1_axis_switch_0_0_axis_switch_v1_1_35_arb_rr
   (m_axis_tready_0_sp_1,
    \gen_tdest_routing.busy_ns ,
    \arb_gnt_r_reg[2]_0 ,
    \gen_tdest_routing.busy_ns_0 ,
    \arb_gnt_r_reg[1]_0 ,
    \gen_tdest_routing.busy_ns_1 ,
    \arb_gnt_r_reg[0]_0 ,
    m_axis_tlast,
    m_axis_tvalid,
    m_axis_tdata,
    SS,
    aclk,
    \gen_tdest_routing.busy_r_reg[0] ,
    \gen_tdest_routing.busy_r_reg[0]_0 ,
    \gen_tdest_routing.busy_r_reg[0]_1 ,
    m_axis_tready,
    s_axis_tvalid,
    \gen_tdest_router.busy_r ,
    s_axis_tdata,
    s_axis_tlast,
    s_req_suppress);
  output m_axis_tready_0_sp_1;
  output [0:0]\gen_tdest_routing.busy_ns ;
  output \arb_gnt_r_reg[2]_0 ;
  output [0:0]\gen_tdest_routing.busy_ns_0 ;
  output \arb_gnt_r_reg[1]_0 ;
  output [0:0]\gen_tdest_routing.busy_ns_1 ;
  output \arb_gnt_r_reg[0]_0 ;
  output [0:0]m_axis_tlast;
  output [0:0]m_axis_tvalid;
  output [7:0]m_axis_tdata;
  input [0:0]SS;
  input aclk;
  input \gen_tdest_routing.busy_r_reg[0] ;
  input \gen_tdest_routing.busy_r_reg[0]_0 ;
  input \gen_tdest_routing.busy_r_reg[0]_1 ;
  input [0:0]m_axis_tready;
  input [2:0]s_axis_tvalid;
  input [2:0]\gen_tdest_router.busy_r ;
  input [23:0]s_axis_tdata;
  input [2:0]s_axis_tlast;
  input [2:0]s_req_suppress;

  wire [0:0]SS;
  wire aclk;
  wire arb_busy_ns;
  wire arb_busy_r;
  wire \arb_gnt_r[0]_i_1_n_0 ;
  wire \arb_gnt_r[1]_i_1_n_0 ;
  wire \arb_gnt_r[2]_i_10_n_0 ;
  wire \arb_gnt_r[2]_i_1_n_0 ;
  wire \arb_gnt_r[2]_i_8_n_0 ;
  wire \arb_gnt_r[2]_i_9_n_0 ;
  wire \arb_gnt_r_reg[0]_0 ;
  wire \arb_gnt_r_reg[1]_0 ;
  wire \arb_gnt_r_reg[2]_0 ;
  wire [2:0]arb_req_i__2;
  wire [1:0]arb_sel_i;
  wire \arb_sel_r[0]_i_1_n_0 ;
  wire \arb_sel_r[1]_i_1_n_0 ;
  wire [0:0]barrel_cntr;
  wire [1:0]barrel_cntr_ns;
  wire \barrel_cntr_reg_n_0_[0] ;
  wire \barrel_cntr_reg_n_0_[1] ;
  wire [1:0]data2;
  wire [1:0]data3;
  wire [0:0]f_mux0_return;
  wire [2:0]\gen_tdest_router.busy_r ;
  wire [0:0]\gen_tdest_routing.busy_ns ;
  wire [0:0]\gen_tdest_routing.busy_ns_0 ;
  wire [0:0]\gen_tdest_routing.busy_ns_1 ;
  wire \gen_tdest_routing.busy_r_reg[0] ;
  wire \gen_tdest_routing.busy_r_reg[0]_0 ;
  wire \gen_tdest_routing.busy_r_reg[0]_1 ;
  wire [7:0]m_axis_tdata;
  wire [0:0]m_axis_tlast;
  wire [0:0]m_axis_tready;
  wire m_axis_tready_0_sn_1;
  wire [0:0]m_axis_tvalid;
  wire \m_axis_tvalid[0]_INST_0_i_1_n_0 ;
  wire \port_priority_r_reg_n_0_[0] ;
  wire \port_priority_r_reg_n_0_[1] ;
  wire [23:0]s_axis_tdata;
  wire [2:0]s_axis_tlast;
  wire [2:0]s_axis_tvalid;
  wire [2:0]s_req_suppress;
  wire [1:0]sel_i;
  wire valid_i;

  assign m_axis_tready_0_sp_1 = m_axis_tready_0_sn_1;
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'hAE)) 
    arb_busy_r_i_1
       (.I0(valid_i),
        .I1(arb_busy_r),
        .I2(m_axis_tready_0_sn_1),
        .O(arb_busy_ns));
  FDRE arb_busy_r_reg
       (.C(aclk),
        .CE(1'b1),
        .D(arb_busy_ns),
        .Q(arb_busy_r),
        .R(SS));
  LUT6 #(
    .INIT(64'h0000000000004500)) 
    \arb_gnt_r[0]_i_1 
       (.I0(SS),
        .I1(m_axis_tready_0_sn_1),
        .I2(arb_busy_r),
        .I3(valid_i),
        .I4(sel_i[1]),
        .I5(sel_i[0]),
        .O(\arb_gnt_r[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000450000000000)) 
    \arb_gnt_r[1]_i_1 
       (.I0(SS),
        .I1(m_axis_tready_0_sn_1),
        .I2(arb_busy_r),
        .I3(valid_i),
        .I4(sel_i[1]),
        .I5(sel_i[0]),
        .O(\arb_gnt_r[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000045000000)) 
    \arb_gnt_r[2]_i_1 
       (.I0(SS),
        .I1(m_axis_tready_0_sn_1),
        .I2(arb_busy_r),
        .I3(valid_i),
        .I4(sel_i[1]),
        .I5(sel_i[0]),
        .O(\arb_gnt_r[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hFCBB3088)) 
    \arb_gnt_r[2]_i_10 
       (.I0(arb_req_i__2[1]),
        .I1(\barrel_cntr_reg_n_0_[0] ),
        .I2(arb_req_i__2[2]),
        .I3(\barrel_cntr_reg_n_0_[1] ),
        .I4(arb_req_i__2[0]),
        .O(\arb_gnt_r[2]_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \arb_gnt_r[2]_i_2 
       (.I0(arb_req_i__2[2]),
        .I1(arb_req_i__2[1]),
        .I2(arb_req_i__2[0]),
        .O(valid_i));
  LUT6 #(
    .INIT(64'hFFFFB8880000B888)) 
    \arb_gnt_r[2]_i_3 
       (.I0(data2[1]),
        .I1(\arb_gnt_r[2]_i_8_n_0 ),
        .I2(data3[1]),
        .I3(\arb_gnt_r[2]_i_9_n_0 ),
        .I4(\arb_gnt_r[2]_i_10_n_0 ),
        .I5(\port_priority_r_reg_n_0_[1] ),
        .O(sel_i[1]));
  LUT6 #(
    .INIT(64'hFFFFB8880000B888)) 
    \arb_gnt_r[2]_i_4 
       (.I0(data2[0]),
        .I1(\arb_gnt_r[2]_i_8_n_0 ),
        .I2(data3[0]),
        .I3(\arb_gnt_r[2]_i_9_n_0 ),
        .I4(\arb_gnt_r[2]_i_10_n_0 ),
        .I5(\port_priority_r_reg_n_0_[0] ),
        .O(sel_i[0]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'h0004)) 
    \arb_gnt_r[2]_i_5 
       (.I0(s_req_suppress[2]),
        .I1(s_axis_tvalid[2]),
        .I2(\arb_gnt_r_reg[2]_0 ),
        .I3(\gen_tdest_routing.busy_r_reg[0] ),
        .O(arb_req_i__2[2]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h0004)) 
    \arb_gnt_r[2]_i_6 
       (.I0(s_req_suppress[1]),
        .I1(s_axis_tvalid[1]),
        .I2(\arb_gnt_r_reg[1]_0 ),
        .I3(\gen_tdest_routing.busy_r_reg[0]_0 ),
        .O(arb_req_i__2[1]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h0004)) 
    \arb_gnt_r[2]_i_7 
       (.I0(s_req_suppress[0]),
        .I1(s_axis_tvalid[0]),
        .I2(\arb_gnt_r_reg[0]_0 ),
        .I3(\gen_tdest_routing.busy_r_reg[0]_1 ),
        .O(arb_req_i__2[0]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hFCBB3088)) 
    \arb_gnt_r[2]_i_8 
       (.I0(arb_req_i__2[2]),
        .I1(\barrel_cntr_reg_n_0_[0] ),
        .I2(arb_req_i__2[0]),
        .I3(\barrel_cntr_reg_n_0_[1] ),
        .I4(arb_req_i__2[1]),
        .O(\arb_gnt_r[2]_i_8_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hFCBB3088)) 
    \arb_gnt_r[2]_i_9 
       (.I0(arb_req_i__2[0]),
        .I1(\barrel_cntr_reg_n_0_[0] ),
        .I2(arb_req_i__2[1]),
        .I3(\barrel_cntr_reg_n_0_[1] ),
        .I4(arb_req_i__2[2]),
        .O(\arb_gnt_r[2]_i_9_n_0 ));
  FDRE \arb_gnt_r_reg[0] 
       (.C(aclk),
        .CE(1'b1),
        .D(\arb_gnt_r[0]_i_1_n_0 ),
        .Q(\arb_gnt_r_reg[0]_0 ),
        .R(1'b0));
  FDRE \arb_gnt_r_reg[1] 
       (.C(aclk),
        .CE(1'b1),
        .D(\arb_gnt_r[1]_i_1_n_0 ),
        .Q(\arb_gnt_r_reg[1]_0 ),
        .R(1'b0));
  FDRE \arb_gnt_r_reg[2] 
       (.C(aclk),
        .CE(1'b1),
        .D(\arb_gnt_r[2]_i_1_n_0 ),
        .Q(\arb_gnt_r_reg[2]_0 ),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hFF2FD000)) 
    \arb_sel_r[0]_i_1 
       (.I0(arb_busy_r),
        .I1(m_axis_tready_0_sn_1),
        .I2(valid_i),
        .I3(sel_i[0]),
        .I4(arb_sel_i[0]),
        .O(\arb_sel_r[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFF2FD000)) 
    \arb_sel_r[1]_i_1 
       (.I0(arb_busy_r),
        .I1(m_axis_tready_0_sn_1),
        .I2(valid_i),
        .I3(sel_i[1]),
        .I4(arb_sel_i[1]),
        .O(\arb_sel_r[1]_i_1_n_0 ));
  FDRE \arb_sel_r_reg[0] 
       (.C(aclk),
        .CE(1'b1),
        .D(\arb_sel_r[0]_i_1_n_0 ),
        .Q(arb_sel_i[0]),
        .R(SS));
  FDRE \arb_sel_r_reg[1] 
       (.C(aclk),
        .CE(1'b1),
        .D(\arb_sel_r[1]_i_1_n_0 ),
        .Q(arb_sel_i[1]),
        .R(SS));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \barrel_cntr[0]_i_1 
       (.I0(\barrel_cntr_reg_n_0_[1] ),
        .I1(\barrel_cntr_reg_n_0_[0] ),
        .O(barrel_cntr_ns[0]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'h4)) 
    \barrel_cntr[1]_i_1 
       (.I0(\barrel_cntr_reg_n_0_[1] ),
        .I1(\barrel_cntr_reg_n_0_[0] ),
        .O(barrel_cntr_ns[1]));
  FDRE \barrel_cntr_reg[0] 
       (.C(aclk),
        .CE(barrel_cntr),
        .D(barrel_cntr_ns[0]),
        .Q(\barrel_cntr_reg_n_0_[0] ),
        .R(SS));
  FDRE \barrel_cntr_reg[1] 
       (.C(aclk),
        .CE(barrel_cntr),
        .D(barrel_cntr_ns[1]),
        .Q(\barrel_cntr_reg_n_0_[1] ),
        .R(SS));
  LUT4 #(
    .INIT(16'h8000)) 
    \busy_r[2]_i_2 
       (.I0(f_mux0_return),
        .I1(\m_axis_tvalid[0]_INST_0_i_1_n_0 ),
        .I2(m_axis_tready),
        .I3(m_axis_tlast),
        .O(m_axis_tready_0_sn_1));
  LUT5 #(
    .INIT(32'h0FAC00AC)) 
    \busy_r[2]_i_3 
       (.I0(s_axis_tvalid[1]),
        .I1(s_axis_tvalid[0]),
        .I2(arb_sel_i[0]),
        .I3(arb_sel_i[1]),
        .I4(s_axis_tvalid[2]),
        .O(f_mux0_return));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'h0E)) 
    \gen_tdest_routing.busy_r[0]_i_1 
       (.I0(\arb_gnt_r_reg[2]_0 ),
        .I1(\gen_tdest_routing.busy_r_reg[0] ),
        .I2(m_axis_tready_0_sn_1),
        .O(\gen_tdest_routing.busy_ns ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'h0E)) 
    \gen_tdest_routing.busy_r[0]_i_1__0 
       (.I0(\arb_gnt_r_reg[1]_0 ),
        .I1(\gen_tdest_routing.busy_r_reg[0]_0 ),
        .I2(m_axis_tready_0_sn_1),
        .O(\gen_tdest_routing.busy_ns_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'h0E)) 
    \gen_tdest_routing.busy_r[0]_i_1__1 
       (.I0(\arb_gnt_r_reg[0]_0 ),
        .I1(\gen_tdest_routing.busy_r_reg[0]_1 ),
        .I2(m_axis_tready_0_sn_1),
        .O(\gen_tdest_routing.busy_ns_1 ));
  LUT5 #(
    .INIT(32'h00AAF0CC)) 
    \m_axis_tdata[0]_INST_0 
       (.I0(s_axis_tdata[16]),
        .I1(s_axis_tdata[0]),
        .I2(s_axis_tdata[8]),
        .I3(arb_sel_i[0]),
        .I4(arb_sel_i[1]),
        .O(m_axis_tdata[0]));
  LUT5 #(
    .INIT(32'h00AAF0CC)) 
    \m_axis_tdata[1]_INST_0 
       (.I0(s_axis_tdata[17]),
        .I1(s_axis_tdata[1]),
        .I2(s_axis_tdata[9]),
        .I3(arb_sel_i[0]),
        .I4(arb_sel_i[1]),
        .O(m_axis_tdata[1]));
  LUT5 #(
    .INIT(32'h00AAF0CC)) 
    \m_axis_tdata[2]_INST_0 
       (.I0(s_axis_tdata[18]),
        .I1(s_axis_tdata[2]),
        .I2(s_axis_tdata[10]),
        .I3(arb_sel_i[0]),
        .I4(arb_sel_i[1]),
        .O(m_axis_tdata[2]));
  LUT5 #(
    .INIT(32'h00AAF0CC)) 
    \m_axis_tdata[3]_INST_0 
       (.I0(s_axis_tdata[19]),
        .I1(s_axis_tdata[3]),
        .I2(s_axis_tdata[11]),
        .I3(arb_sel_i[0]),
        .I4(arb_sel_i[1]),
        .O(m_axis_tdata[3]));
  LUT5 #(
    .INIT(32'h00AAF0CC)) 
    \m_axis_tdata[4]_INST_0 
       (.I0(s_axis_tdata[20]),
        .I1(s_axis_tdata[4]),
        .I2(s_axis_tdata[12]),
        .I3(arb_sel_i[0]),
        .I4(arb_sel_i[1]),
        .O(m_axis_tdata[4]));
  LUT5 #(
    .INIT(32'h00AAF0CC)) 
    \m_axis_tdata[5]_INST_0 
       (.I0(s_axis_tdata[21]),
        .I1(s_axis_tdata[5]),
        .I2(s_axis_tdata[13]),
        .I3(arb_sel_i[0]),
        .I4(arb_sel_i[1]),
        .O(m_axis_tdata[5]));
  LUT5 #(
    .INIT(32'h00AAF0CC)) 
    \m_axis_tdata[6]_INST_0 
       (.I0(s_axis_tdata[22]),
        .I1(s_axis_tdata[6]),
        .I2(s_axis_tdata[14]),
        .I3(arb_sel_i[0]),
        .I4(arb_sel_i[1]),
        .O(m_axis_tdata[6]));
  LUT5 #(
    .INIT(32'h00AAF0CC)) 
    \m_axis_tdata[7]_INST_0 
       (.I0(s_axis_tdata[23]),
        .I1(s_axis_tdata[7]),
        .I2(s_axis_tdata[15]),
        .I3(arb_sel_i[0]),
        .I4(arb_sel_i[1]),
        .O(m_axis_tdata[7]));
  LUT5 #(
    .INIT(32'h00AAF0CC)) 
    \m_axis_tlast[0]_INST_0 
       (.I0(s_axis_tlast[2]),
        .I1(s_axis_tlast[0]),
        .I2(s_axis_tlast[1]),
        .I3(arb_sel_i[0]),
        .I4(arb_sel_i[1]),
        .O(m_axis_tlast));
  LUT6 #(
    .INIT(64'h3B380B0800000000)) 
    \m_axis_tvalid[0]_INST_0 
       (.I0(s_axis_tvalid[2]),
        .I1(arb_sel_i[1]),
        .I2(arb_sel_i[0]),
        .I3(s_axis_tvalid[0]),
        .I4(s_axis_tvalid[1]),
        .I5(\m_axis_tvalid[0]_INST_0_i_1_n_0 ),
        .O(m_axis_tvalid));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \m_axis_tvalid[0]_INST_0_i_1 
       (.I0(\arb_gnt_r_reg[2]_0 ),
        .I1(\gen_tdest_router.busy_r [2]),
        .I2(\arb_gnt_r_reg[1]_0 ),
        .I3(\gen_tdest_router.busy_r [1]),
        .I4(\gen_tdest_router.busy_r [0]),
        .I5(\arb_gnt_r_reg[0]_0 ),
        .O(\m_axis_tvalid[0]_INST_0_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFFFD)) 
    \port_priority_r[5]_i_1 
       (.I0(arb_busy_r),
        .I1(\arb_gnt_r_reg[2]_0 ),
        .I2(\arb_gnt_r_reg[1]_0 ),
        .I3(\arb_gnt_r_reg[0]_0 ),
        .O(barrel_cntr));
  FDRE \port_priority_r_reg[0] 
       (.C(aclk),
        .CE(barrel_cntr),
        .D(data2[0]),
        .Q(\port_priority_r_reg_n_0_[0] ),
        .R(SS));
  FDRE \port_priority_r_reg[1] 
       (.C(aclk),
        .CE(barrel_cntr),
        .D(data2[1]),
        .Q(\port_priority_r_reg_n_0_[1] ),
        .R(SS));
  FDSE \port_priority_r_reg[2] 
       (.C(aclk),
        .CE(barrel_cntr),
        .D(data3[0]),
        .Q(data2[0]),
        .S(SS));
  FDRE \port_priority_r_reg[3] 
       (.C(aclk),
        .CE(barrel_cntr),
        .D(data3[1]),
        .Q(data2[1]),
        .R(SS));
  FDRE \port_priority_r_reg[4] 
       (.C(aclk),
        .CE(barrel_cntr),
        .D(\port_priority_r_reg_n_0_[0] ),
        .Q(data3[0]),
        .R(SS));
  FDSE \port_priority_r_reg[5] 
       (.C(aclk),
        .CE(barrel_cntr),
        .D(\port_priority_r_reg_n_0_[1] ),
        .Q(data3[1]),
        .S(SS));
endmodule

(* C_ARB_ALGORITHM = "0" *) (* C_ARB_ON_MAX_XFERS = "0" *) (* C_ARB_ON_NUM_CYCLES = "0" *) 
(* C_ARB_ON_TLAST = "1" *) (* C_AXIS_SIGNAL_SET = "19" *) (* C_AXIS_TDATA_WIDTH = "8" *) 
(* C_AXIS_TDEST_WIDTH = "1" *) (* C_AXIS_TID_WIDTH = "1" *) (* C_AXIS_TUSER_WIDTH = "1" *) 
(* C_COMMON_CLOCK = "0" *) (* C_DECODER_REG = "0" *) (* C_FAMILY = "zynq" *) 
(* C_INCLUDE_ARBITER = "1" *) (* C_LOG_SI_SLOTS = "2" *) (* C_M_AXIS_BASETDEST_ARRAY = "1'b0" *) 
(* C_M_AXIS_CONNECTIVITY_ARRAY = "3'b111" *) (* C_M_AXIS_HIGHTDEST_ARRAY = "1'b0" *) (* C_NUM_MI_SLOTS = "1" *) 
(* C_NUM_SI_SLOTS = "3" *) (* C_OUTPUT_REG = "0" *) (* C_ROUTING_MODE = "0" *) 
(* C_S_AXI_CTRL_ADDR_WIDTH = "7" *) (* C_S_AXI_CTRL_DATA_WIDTH = "32" *) (* DowngradeIPIdentifiedWarnings = "yes" *) 
(* G_INDX_SS_TDATA = "1" *) (* G_INDX_SS_TDEST = "6" *) (* G_INDX_SS_TID = "5" *) 
(* G_INDX_SS_TKEEP = "3" *) (* G_INDX_SS_TLAST = "4" *) (* G_INDX_SS_TREADY = "0" *) 
(* G_INDX_SS_TSTRB = "2" *) (* G_INDX_SS_TUSER = "7" *) (* G_MASK_SS_TDATA = "2" *) 
(* G_MASK_SS_TDEST = "64" *) (* G_MASK_SS_TID = "32" *) (* G_MASK_SS_TKEEP = "8" *) 
(* G_MASK_SS_TLAST = "16" *) (* G_MASK_SS_TREADY = "1" *) (* G_MASK_SS_TSTRB = "4" *) 
(* G_MASK_SS_TUSER = "128" *) (* G_TASK_SEVERITY_ERR = "2" *) (* G_TASK_SEVERITY_INFO = "0" *) 
(* G_TASK_SEVERITY_WARNING = "1" *) (* LP_CTRL_REG_WIDTH = "20" *) (* LP_MERGEDOWN_MUX = "0" *) 
(* LP_NUM_SYNCHRONIZER_STAGES = "4" *) (* ORIG_REF_NAME = "axis_switch_v1_1_35_axis_switch" *) (* P_DECODER_CONNECTIVITY_ARRAY = "3'b111" *) 
(* P_SINGLE_SLAVE_CONNECTIVITY_ARRAY = "1'b0" *) (* P_TPAYLOAD_WIDTH = "9" *) 
module design_1_axis_switch_0_0_axis_switch_v1_1_35_axis_switch
   (aclk,
    aresetn,
    aclken,
    s_axis_tvalid,
    s_axis_tready,
    s_axis_tdata,
    s_axis_tstrb,
    s_axis_tkeep,
    s_axis_tlast,
    s_axis_tid,
    s_axis_tdest,
    s_axis_tuser,
    m_axis_tvalid,
    m_axis_tready,
    m_axis_tdata,
    m_axis_tstrb,
    m_axis_tkeep,
    m_axis_tlast,
    m_axis_tid,
    m_axis_tdest,
    m_axis_tuser,
    arb_req,
    arb_done,
    arb_gnt,
    arb_sel,
    arb_last,
    arb_id,
    arb_dest,
    arb_user,
    s_req_suppress,
    s_axi_ctrl_aclk,
    s_axi_ctrl_aresetn,
    s_axi_ctrl_awvalid,
    s_axi_ctrl_awready,
    s_axi_ctrl_awaddr,
    s_axi_ctrl_wvalid,
    s_axi_ctrl_wready,
    s_axi_ctrl_wdata,
    s_axi_ctrl_bvalid,
    s_axi_ctrl_bready,
    s_axi_ctrl_bresp,
    s_axi_ctrl_arvalid,
    s_axi_ctrl_arready,
    s_axi_ctrl_araddr,
    s_axi_ctrl_rvalid,
    s_axi_ctrl_rready,
    s_axi_ctrl_rdata,
    s_axi_ctrl_rresp,
    s_decode_err);
  input aclk;
  input aresetn;
  input aclken;
  input [2:0]s_axis_tvalid;
  output [2:0]s_axis_tready;
  input [23:0]s_axis_tdata;
  input [2:0]s_axis_tstrb;
  input [2:0]s_axis_tkeep;
  input [2:0]s_axis_tlast;
  input [2:0]s_axis_tid;
  input [2:0]s_axis_tdest;
  input [2:0]s_axis_tuser;
  output [0:0]m_axis_tvalid;
  input [0:0]m_axis_tready;
  output [7:0]m_axis_tdata;
  output [0:0]m_axis_tstrb;
  output [0:0]m_axis_tkeep;
  output [0:0]m_axis_tlast;
  output [0:0]m_axis_tid;
  output [0:0]m_axis_tdest;
  output [0:0]m_axis_tuser;
  output [2:0]arb_req;
  output [0:0]arb_done;
  input [2:0]arb_gnt;
  input [1:0]arb_sel;
  output [2:0]arb_last;
  output [2:0]arb_id;
  output [2:0]arb_dest;
  output [2:0]arb_user;
  input [2:0]s_req_suppress;
  input s_axi_ctrl_aclk;
  input s_axi_ctrl_aresetn;
  input s_axi_ctrl_awvalid;
  output s_axi_ctrl_awready;
  input [6:0]s_axi_ctrl_awaddr;
  input s_axi_ctrl_wvalid;
  output s_axi_ctrl_wready;
  input [31:0]s_axi_ctrl_wdata;
  output s_axi_ctrl_bvalid;
  input s_axi_ctrl_bready;
  output [1:0]s_axi_ctrl_bresp;
  input s_axi_ctrl_arvalid;
  output s_axi_ctrl_arready;
  input [6:0]s_axi_ctrl_araddr;
  output s_axi_ctrl_rvalid;
  input s_axi_ctrl_rready;
  output [31:0]s_axi_ctrl_rdata;
  output [1:0]s_axi_ctrl_rresp;
  output [2:0]s_decode_err;

  wire \<const0> ;
  wire aclk;
  wire [0:0]arb_done_i;
  wire [2:0]arb_gnt_i;
  wire areset;
  wire aresetn;
  wire \gen_decoder[0].axisc_decoder_0_n_0 ;
  wire \gen_decoder[1].axisc_decoder_0_n_0 ;
  wire \gen_decoder[2].axisc_decoder_0_n_0 ;
  wire [2:0]\gen_tdest_router.busy_r ;
  wire [0:0]\gen_tdest_routing.busy_ns ;
  wire [0:0]\gen_tdest_routing.busy_ns_0 ;
  wire [0:0]\gen_tdest_routing.busy_ns_1 ;
  wire [7:0]m_axis_tdata;
  wire [0:0]m_axis_tlast;
  wire [0:0]m_axis_tready;
  wire [0:0]m_axis_tvalid;
  wire [23:0]s_axis_tdata;
  wire [2:0]s_axis_tlast;
  wire [2:0]s_axis_tready;
  wire [2:0]s_axis_tvalid;
  wire [2:0]s_req_suppress;

  assign arb_dest[2] = \<const0> ;
  assign arb_dest[1] = \<const0> ;
  assign arb_dest[0] = \<const0> ;
  assign arb_done[0] = \<const0> ;
  assign arb_id[2] = \<const0> ;
  assign arb_id[1] = \<const0> ;
  assign arb_id[0] = \<const0> ;
  assign arb_last[2] = \<const0> ;
  assign arb_last[1] = \<const0> ;
  assign arb_last[0] = \<const0> ;
  assign arb_req[2] = \<const0> ;
  assign arb_req[1] = \<const0> ;
  assign arb_req[0] = \<const0> ;
  assign arb_user[2] = \<const0> ;
  assign arb_user[1] = \<const0> ;
  assign arb_user[0] = \<const0> ;
  assign m_axis_tdest[0] = \<const0> ;
  assign m_axis_tid[0] = \<const0> ;
  assign m_axis_tkeep[0] = \<const0> ;
  assign m_axis_tstrb[0] = \<const0> ;
  assign m_axis_tuser[0] = \<const0> ;
  assign s_axi_ctrl_arready = \<const0> ;
  assign s_axi_ctrl_awready = \<const0> ;
  assign s_axi_ctrl_bresp[1] = \<const0> ;
  assign s_axi_ctrl_bresp[0] = \<const0> ;
  assign s_axi_ctrl_bvalid = \<const0> ;
  assign s_axi_ctrl_rdata[31] = \<const0> ;
  assign s_axi_ctrl_rdata[30] = \<const0> ;
  assign s_axi_ctrl_rdata[29] = \<const0> ;
  assign s_axi_ctrl_rdata[28] = \<const0> ;
  assign s_axi_ctrl_rdata[27] = \<const0> ;
  assign s_axi_ctrl_rdata[26] = \<const0> ;
  assign s_axi_ctrl_rdata[25] = \<const0> ;
  assign s_axi_ctrl_rdata[24] = \<const0> ;
  assign s_axi_ctrl_rdata[23] = \<const0> ;
  assign s_axi_ctrl_rdata[22] = \<const0> ;
  assign s_axi_ctrl_rdata[21] = \<const0> ;
  assign s_axi_ctrl_rdata[20] = \<const0> ;
  assign s_axi_ctrl_rdata[19] = \<const0> ;
  assign s_axi_ctrl_rdata[18] = \<const0> ;
  assign s_axi_ctrl_rdata[17] = \<const0> ;
  assign s_axi_ctrl_rdata[16] = \<const0> ;
  assign s_axi_ctrl_rdata[15] = \<const0> ;
  assign s_axi_ctrl_rdata[14] = \<const0> ;
  assign s_axi_ctrl_rdata[13] = \<const0> ;
  assign s_axi_ctrl_rdata[12] = \<const0> ;
  assign s_axi_ctrl_rdata[11] = \<const0> ;
  assign s_axi_ctrl_rdata[10] = \<const0> ;
  assign s_axi_ctrl_rdata[9] = \<const0> ;
  assign s_axi_ctrl_rdata[8] = \<const0> ;
  assign s_axi_ctrl_rdata[7] = \<const0> ;
  assign s_axi_ctrl_rdata[6] = \<const0> ;
  assign s_axi_ctrl_rdata[5] = \<const0> ;
  assign s_axi_ctrl_rdata[4] = \<const0> ;
  assign s_axi_ctrl_rdata[3] = \<const0> ;
  assign s_axi_ctrl_rdata[2] = \<const0> ;
  assign s_axi_ctrl_rdata[1] = \<const0> ;
  assign s_axi_ctrl_rdata[0] = \<const0> ;
  assign s_axi_ctrl_rresp[1] = \<const0> ;
  assign s_axi_ctrl_rresp[0] = \<const0> ;
  assign s_axi_ctrl_rvalid = \<const0> ;
  assign s_axi_ctrl_wready = \<const0> ;
  assign s_decode_err[2] = \<const0> ;
  assign s_decode_err[1] = \<const0> ;
  assign s_decode_err[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  design_1_axis_switch_0_0_axis_switch_v1_1_35_axisc_decoder \gen_decoder[0].axisc_decoder_0 
       (.aclk(aclk),
        .areset(areset),
        .\gen_tdest_routing.busy_ns (\gen_tdest_routing.busy_ns ),
        .\gen_tdest_routing.busy_r_reg[0]_0 (\gen_decoder[0].axisc_decoder_0_n_0 ));
  design_1_axis_switch_0_0_axis_switch_v1_1_35_axisc_decoder_0 \gen_decoder[1].axisc_decoder_0 
       (.aclk(aclk),
        .areset(areset),
        .\gen_tdest_routing.busy_ns (\gen_tdest_routing.busy_ns_0 ),
        .\gen_tdest_routing.busy_r_reg[0]_0 (\gen_decoder[1].axisc_decoder_0_n_0 ));
  design_1_axis_switch_0_0_axis_switch_v1_1_35_axisc_decoder_1 \gen_decoder[2].axisc_decoder_0 
       (.aclk(aclk),
        .areset(areset),
        .\gen_tdest_routing.busy_ns (\gen_tdest_routing.busy_ns_1 ),
        .\gen_tdest_routing.busy_r_reg[0]_0 (\gen_decoder[2].axisc_decoder_0_n_0 ));
  design_1_axis_switch_0_0_axis_switch_v1_1_35_axis_switch_arbiter \gen_int_arbiter.gen_arbiter.axis_switch_v1_1_35_axis_switch_arbiter 
       (.aclk(aclk),
        .arb_done_i(arb_done_i),
        .arb_gnt_i(arb_gnt_i),
        .areset(areset),
        .aresetn(aresetn),
        .\gen_tdest_router.busy_r (\gen_tdest_router.busy_r ),
        .\gen_tdest_routing.busy_ns (\gen_tdest_routing.busy_ns_1 ),
        .\gen_tdest_routing.busy_ns_0 (\gen_tdest_routing.busy_ns_0 ),
        .\gen_tdest_routing.busy_ns_1 (\gen_tdest_routing.busy_ns ),
        .\gen_tdest_routing.busy_r_reg[0] (\gen_decoder[2].axisc_decoder_0_n_0 ),
        .\gen_tdest_routing.busy_r_reg[0]_0 (\gen_decoder[1].axisc_decoder_0_n_0 ),
        .\gen_tdest_routing.busy_r_reg[0]_1 (\gen_decoder[0].axisc_decoder_0_n_0 ),
        .m_axis_tdata(m_axis_tdata),
        .m_axis_tlast(m_axis_tlast),
        .m_axis_tready(m_axis_tready),
        .m_axis_tvalid(m_axis_tvalid),
        .s_axis_tdata(s_axis_tdata),
        .s_axis_tlast(s_axis_tlast),
        .s_axis_tvalid(s_axis_tvalid),
        .s_req_suppress(s_req_suppress));
  design_1_axis_switch_0_0_axis_switch_v1_1_35_axisc_transfer_mux \gen_transfer_mux[0].axisc_transfer_mux_0 
       (.aclk(aclk),
        .arb_done_i(arb_done_i),
        .arb_gnt_i(arb_gnt_i),
        .areset(areset),
        .\gen_tdest_router.busy_r (\gen_tdest_router.busy_r ),
        .m_axis_tready(m_axis_tready),
        .s_axis_tready(s_axis_tready),
        .s_axis_tvalid(s_axis_tvalid));
endmodule

(* ORIG_REF_NAME = "axis_switch_v1_1_35_axis_switch_arbiter" *) 
module design_1_axis_switch_0_0_axis_switch_v1_1_35_axis_switch_arbiter
   (areset,
    arb_done_i,
    \gen_tdest_routing.busy_ns ,
    arb_gnt_i,
    \gen_tdest_routing.busy_ns_0 ,
    \gen_tdest_routing.busy_ns_1 ,
    m_axis_tlast,
    m_axis_tvalid,
    m_axis_tdata,
    aclk,
    \gen_tdest_routing.busy_r_reg[0] ,
    \gen_tdest_routing.busy_r_reg[0]_0 ,
    \gen_tdest_routing.busy_r_reg[0]_1 ,
    m_axis_tready,
    s_axis_tvalid,
    \gen_tdest_router.busy_r ,
    s_axis_tdata,
    s_axis_tlast,
    s_req_suppress,
    aresetn);
  output areset;
  output [0:0]arb_done_i;
  output [0:0]\gen_tdest_routing.busy_ns ;
  output [2:0]arb_gnt_i;
  output [0:0]\gen_tdest_routing.busy_ns_0 ;
  output [0:0]\gen_tdest_routing.busy_ns_1 ;
  output [0:0]m_axis_tlast;
  output [0:0]m_axis_tvalid;
  output [7:0]m_axis_tdata;
  input aclk;
  input \gen_tdest_routing.busy_r_reg[0] ;
  input \gen_tdest_routing.busy_r_reg[0]_0 ;
  input \gen_tdest_routing.busy_r_reg[0]_1 ;
  input [0:0]m_axis_tready;
  input [2:0]s_axis_tvalid;
  input [2:0]\gen_tdest_router.busy_r ;
  input [23:0]s_axis_tdata;
  input [2:0]s_axis_tlast;
  input [2:0]s_req_suppress;
  input aresetn;

  wire aclk;
  wire [0:0]arb_done_i;
  wire [2:0]arb_gnt_i;
  wire areset;
  wire aresetn;
  wire [2:0]\gen_tdest_router.busy_r ;
  wire [0:0]\gen_tdest_routing.busy_ns ;
  wire [0:0]\gen_tdest_routing.busy_ns_0 ;
  wire [0:0]\gen_tdest_routing.busy_ns_1 ;
  wire \gen_tdest_routing.busy_r_reg[0] ;
  wire \gen_tdest_routing.busy_r_reg[0]_0 ;
  wire \gen_tdest_routing.busy_r_reg[0]_1 ;
  wire [7:0]m_axis_tdata;
  wire [0:0]m_axis_tlast;
  wire [0:0]m_axis_tready;
  wire [0:0]m_axis_tvalid;
  wire p_0_in;
  wire [23:0]s_axis_tdata;
  wire [2:0]s_axis_tlast;
  wire [2:0]s_axis_tvalid;
  wire [2:0]s_req_suppress;

  LUT1 #(
    .INIT(2'h1)) 
    areset_i_1
       (.I0(aresetn),
        .O(p_0_in));
  FDRE areset_reg
       (.C(aclk),
        .CE(1'b1),
        .D(p_0_in),
        .Q(areset),
        .R(1'b0));
  design_1_axis_switch_0_0_axis_switch_v1_1_35_arb_rr \gen_mi_arb[0].gen_arb_algorithm.gen_round_robin.inst_arb_rr_0 
       (.SS(areset),
        .aclk(aclk),
        .\arb_gnt_r_reg[0]_0 (arb_gnt_i[0]),
        .\arb_gnt_r_reg[1]_0 (arb_gnt_i[1]),
        .\arb_gnt_r_reg[2]_0 (arb_gnt_i[2]),
        .\gen_tdest_router.busy_r (\gen_tdest_router.busy_r ),
        .\gen_tdest_routing.busy_ns (\gen_tdest_routing.busy_ns ),
        .\gen_tdest_routing.busy_ns_0 (\gen_tdest_routing.busy_ns_0 ),
        .\gen_tdest_routing.busy_ns_1 (\gen_tdest_routing.busy_ns_1 ),
        .\gen_tdest_routing.busy_r_reg[0] (\gen_tdest_routing.busy_r_reg[0] ),
        .\gen_tdest_routing.busy_r_reg[0]_0 (\gen_tdest_routing.busy_r_reg[0]_0 ),
        .\gen_tdest_routing.busy_r_reg[0]_1 (\gen_tdest_routing.busy_r_reg[0]_1 ),
        .m_axis_tdata(m_axis_tdata),
        .m_axis_tlast(m_axis_tlast),
        .m_axis_tready(m_axis_tready),
        .m_axis_tready_0_sp_1(arb_done_i),
        .m_axis_tvalid(m_axis_tvalid),
        .s_axis_tdata(s_axis_tdata),
        .s_axis_tlast(s_axis_tlast),
        .s_axis_tvalid(s_axis_tvalid),
        .s_req_suppress(s_req_suppress));
endmodule

(* ORIG_REF_NAME = "axis_switch_v1_1_35_axisc_arb_responder" *) 
module design_1_axis_switch_0_0_axis_switch_v1_1_35_axisc_arb_responder
   (s_axis_tready,
    \gen_tdest_router.busy_r ,
    s_axis_tvalid,
    m_axis_tready,
    arb_gnt_i,
    arb_done_i,
    areset,
    aclk);
  output [2:0]s_axis_tready;
  output [2:0]\gen_tdest_router.busy_r ;
  input [2:0]s_axis_tvalid;
  input [0:0]m_axis_tready;
  input [2:0]arb_gnt_i;
  input [0:0]arb_done_i;
  input areset;
  input aclk;

  wire aclk;
  wire [0:0]arb_done_i;
  wire [2:0]arb_gnt_i;
  wire areset;
  wire \busy_r[0]_i_1_n_0 ;
  wire \busy_r[1]_i_1_n_0 ;
  wire \busy_r[2]_i_1_n_0 ;
  wire [2:0]\gen_tdest_router.busy_r ;
  wire [0:0]m_axis_tready;
  wire [2:0]s_axis_tready;
  wire [2:0]s_axis_tvalid;

  LUT4 #(
    .INIT(16'h000E)) 
    \busy_r[0]_i_1 
       (.I0(\gen_tdest_router.busy_r [0]),
        .I1(arb_gnt_i[0]),
        .I2(arb_done_i),
        .I3(areset),
        .O(\busy_r[0]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h000E)) 
    \busy_r[1]_i_1 
       (.I0(\gen_tdest_router.busy_r [1]),
        .I1(arb_gnt_i[1]),
        .I2(arb_done_i),
        .I3(areset),
        .O(\busy_r[1]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h000E)) 
    \busy_r[2]_i_1 
       (.I0(\gen_tdest_router.busy_r [2]),
        .I1(arb_gnt_i[2]),
        .I2(arb_done_i),
        .I3(areset),
        .O(\busy_r[2]_i_1_n_0 ));
  FDRE \busy_r_reg[0] 
       (.C(aclk),
        .CE(1'b1),
        .D(\busy_r[0]_i_1_n_0 ),
        .Q(\gen_tdest_router.busy_r [0]),
        .R(1'b0));
  FDRE \busy_r_reg[1] 
       (.C(aclk),
        .CE(1'b1),
        .D(\busy_r[1]_i_1_n_0 ),
        .Q(\gen_tdest_router.busy_r [1]),
        .R(1'b0));
  FDRE \busy_r_reg[2] 
       (.C(aclk),
        .CE(1'b1),
        .D(\busy_r[2]_i_1_n_0 ),
        .Q(\gen_tdest_router.busy_r [2]),
        .R(1'b0));
  LUT4 #(
    .INIT(16'h8880)) 
    \s_axis_tready[0]_INST_0 
       (.I0(s_axis_tvalid[0]),
        .I1(m_axis_tready),
        .I2(\gen_tdest_router.busy_r [0]),
        .I3(arb_gnt_i[0]),
        .O(s_axis_tready[0]));
  LUT4 #(
    .INIT(16'h8880)) 
    \s_axis_tready[1]_INST_0 
       (.I0(s_axis_tvalid[1]),
        .I1(m_axis_tready),
        .I2(\gen_tdest_router.busy_r [1]),
        .I3(arb_gnt_i[1]),
        .O(s_axis_tready[1]));
  LUT4 #(
    .INIT(16'h8880)) 
    \s_axis_tready[2]_INST_0 
       (.I0(s_axis_tvalid[2]),
        .I1(m_axis_tready),
        .I2(\gen_tdest_router.busy_r [2]),
        .I3(arb_gnt_i[2]),
        .O(s_axis_tready[2]));
endmodule

(* ORIG_REF_NAME = "axis_switch_v1_1_35_axisc_decoder" *) 
module design_1_axis_switch_0_0_axis_switch_v1_1_35_axisc_decoder
   (\gen_tdest_routing.busy_r_reg[0]_0 ,
    areset,
    \gen_tdest_routing.busy_ns ,
    aclk);
  output \gen_tdest_routing.busy_r_reg[0]_0 ;
  input areset;
  input [0:0]\gen_tdest_routing.busy_ns ;
  input aclk;

  wire aclk;
  wire areset;
  wire [0:0]\gen_tdest_routing.busy_ns ;
  wire \gen_tdest_routing.busy_r_reg[0]_0 ;

  FDRE \gen_tdest_routing.busy_r_reg[0] 
       (.C(aclk),
        .CE(1'b1),
        .D(\gen_tdest_routing.busy_ns ),
        .Q(\gen_tdest_routing.busy_r_reg[0]_0 ),
        .R(areset));
endmodule

(* ORIG_REF_NAME = "axis_switch_v1_1_35_axisc_decoder" *) 
module design_1_axis_switch_0_0_axis_switch_v1_1_35_axisc_decoder_0
   (\gen_tdest_routing.busy_r_reg[0]_0 ,
    areset,
    \gen_tdest_routing.busy_ns ,
    aclk);
  output \gen_tdest_routing.busy_r_reg[0]_0 ;
  input areset;
  input [0:0]\gen_tdest_routing.busy_ns ;
  input aclk;

  wire aclk;
  wire areset;
  wire [0:0]\gen_tdest_routing.busy_ns ;
  wire \gen_tdest_routing.busy_r_reg[0]_0 ;

  FDRE \gen_tdest_routing.busy_r_reg[0] 
       (.C(aclk),
        .CE(1'b1),
        .D(\gen_tdest_routing.busy_ns ),
        .Q(\gen_tdest_routing.busy_r_reg[0]_0 ),
        .R(areset));
endmodule

(* ORIG_REF_NAME = "axis_switch_v1_1_35_axisc_decoder" *) 
module design_1_axis_switch_0_0_axis_switch_v1_1_35_axisc_decoder_1
   (\gen_tdest_routing.busy_r_reg[0]_0 ,
    areset,
    \gen_tdest_routing.busy_ns ,
    aclk);
  output \gen_tdest_routing.busy_r_reg[0]_0 ;
  input areset;
  input [0:0]\gen_tdest_routing.busy_ns ;
  input aclk;

  wire aclk;
  wire areset;
  wire [0:0]\gen_tdest_routing.busy_ns ;
  wire \gen_tdest_routing.busy_r_reg[0]_0 ;

  FDRE \gen_tdest_routing.busy_r_reg[0] 
       (.C(aclk),
        .CE(1'b1),
        .D(\gen_tdest_routing.busy_ns ),
        .Q(\gen_tdest_routing.busy_r_reg[0]_0 ),
        .R(areset));
endmodule

(* ORIG_REF_NAME = "axis_switch_v1_1_35_axisc_transfer_mux" *) 
module design_1_axis_switch_0_0_axis_switch_v1_1_35_axisc_transfer_mux
   (s_axis_tready,
    \gen_tdest_router.busy_r ,
    s_axis_tvalid,
    m_axis_tready,
    arb_gnt_i,
    arb_done_i,
    areset,
    aclk);
  output [2:0]s_axis_tready;
  output [2:0]\gen_tdest_router.busy_r ;
  input [2:0]s_axis_tvalid;
  input [0:0]m_axis_tready;
  input [2:0]arb_gnt_i;
  input [0:0]arb_done_i;
  input areset;
  input aclk;

  wire aclk;
  wire [0:0]arb_done_i;
  wire [2:0]arb_gnt_i;
  wire areset;
  wire [2:0]\gen_tdest_router.busy_r ;
  wire [0:0]m_axis_tready;
  wire [2:0]s_axis_tready;
  wire [2:0]s_axis_tvalid;

  design_1_axis_switch_0_0_axis_switch_v1_1_35_axisc_arb_responder \gen_tdest_router.axisc_arb_responder 
       (.aclk(aclk),
        .arb_done_i(arb_done_i),
        .arb_gnt_i(arb_gnt_i),
        .areset(areset),
        .\gen_tdest_router.busy_r (\gen_tdest_router.busy_r ),
        .m_axis_tready(m_axis_tready),
        .s_axis_tready(s_axis_tready),
        .s_axis_tvalid(s_axis_tvalid));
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
