// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
// Date        : Tue Dec  8 19:56:35 2026
// Host        : fedora running 64-bit Fedora Linux 44 (Workstation Edition)
// Command     : write_verilog -force -mode funcsim
//               /home/alexolaru131/Parallel-Processors/fpga/fpga.gen/sources_1/bd/design_1/ip/design_1_rgb_0_0/design_1_rgb_0_0_sim_netlist.v
// Design      : design_1_rgb_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_rgb_0_0,rgb,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "rgb,Vivado 2025.2" *) 
(* NotValidForBitStream *)
module design_1_rgb_0_0
   (clk,
    reset_n,
    rgb_led);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0" *) input clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 reset_n RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME reset_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input reset_n;
  output [2:0]rgb_led;

  wire clk;
  wire reset_n;
  wire [2:0]rgb_led;

  design_1_rgb_0_0_rgb inst
       (.clk(clk),
        .reset_n(reset_n),
        .rgb_led(rgb_led));
endmodule

(* ORIG_REF_NAME = "rgb" *) 
module design_1_rgb_0_0_rgb
   (rgb_led,
    clk,
    reset_n);
  output [2:0]rgb_led;
  input clk;
  input reset_n;

  wire [0:0]blend;
  wire \blend[0]_i_1_n_0 ;
  wire \blend[1]_i_1_n_0 ;
  wire \blend[2]_i_1_n_0 ;
  wire \blend[3]_i_1_n_0 ;
  wire \blend[4]_i_1_n_0 ;
  wire \blend[5]_i_1_n_0 ;
  wire \blend[6]_i_1_n_0 ;
  wire \blend[7]_i_2_n_0 ;
  wire \blend_reg_n_0_[0] ;
  wire \blend_reg_n_0_[1] ;
  wire \blend_reg_n_0_[2] ;
  wire \blend_reg_n_0_[3] ;
  wire \blend_reg_n_0_[4] ;
  wire \blend_reg_n_0_[5] ;
  wire \blend_reg_n_0_[6] ;
  wire \blend_reg_n_0_[7] ;
  wire clk;
  wire [17:1]data0;
  wire [17:0]fade_timer;
  wire fade_timer0_carry__0_n_0;
  wire fade_timer0_carry__0_n_1;
  wire fade_timer0_carry__0_n_2;
  wire fade_timer0_carry__0_n_3;
  wire fade_timer0_carry__1_n_0;
  wire fade_timer0_carry__1_n_1;
  wire fade_timer0_carry__1_n_2;
  wire fade_timer0_carry__1_n_3;
  wire fade_timer0_carry__2_n_0;
  wire fade_timer0_carry__2_n_1;
  wire fade_timer0_carry__2_n_2;
  wire fade_timer0_carry__2_n_3;
  wire fade_timer0_carry_n_0;
  wire fade_timer0_carry_n_1;
  wire fade_timer0_carry_n_2;
  wire fade_timer0_carry_n_3;
  wire \fade_timer[17]_i_2_n_0 ;
  wire \fade_timer[17]_i_3_n_0 ;
  wire \fade_timer[17]_i_4_n_0 ;
  wire \fade_timer[17]_i_5_n_0 ;
  wire \fade_timer[17]_i_6_n_0 ;
  wire \fade_timer[17]_i_7_n_0 ;
  wire [17:0]fade_timer_0;
  wire i__carry_i_1__0_n_0;
  wire i__carry_i_1_n_0;
  wire i__carry_i_2__0_n_0;
  wire i__carry_i_2_n_0;
  wire i__carry_i_3__0_n_0;
  wire i__carry_i_3_n_0;
  wire i__carry_i_4__0_n_0;
  wire i__carry_i_4_n_0;
  wire i__carry_i_5__0_n_0;
  wire i__carry_i_5_n_0;
  wire i__carry_i_6__0_n_0;
  wire i__carry_i_6_n_0;
  wire i__carry_i_7__0_n_0;
  wire i__carry_i_7_n_0;
  wire i__carry_i_8__0_n_0;
  wire i__carry_i_8_n_0;
  wire [7:1]p_0_in;
  wire [7:1]p_0_in__0;
  wire [7:1]p_0_in__1;
  wire reset_n;
  wire [2:0]rgb_led;
  wire rgb_led2;
  wire rgb_led21_in;
  wire rgb_led24_in;
  wire rgb_led2_carry_i_1_n_0;
  wire rgb_led2_carry_i_2_n_0;
  wire rgb_led2_carry_i_3_n_0;
  wire rgb_led2_carry_i_4_n_0;
  wire rgb_led2_carry_i_5_n_0;
  wire rgb_led2_carry_i_6_n_0;
  wire rgb_led2_carry_i_7_n_0;
  wire rgb_led2_carry_i_8_n_0;
  wire rgb_led2_carry_n_1;
  wire rgb_led2_carry_n_2;
  wire rgb_led2_carry_n_3;
  wire \rgb_led2_inferred__0/i__carry_n_1 ;
  wire \rgb_led2_inferred__0/i__carry_n_2 ;
  wire \rgb_led2_inferred__0/i__carry_n_3 ;
  wire \rgb_led2_inferred__1/i__carry_n_1 ;
  wire \rgb_led2_inferred__1/i__carry_n_2 ;
  wire \rgb_led2_inferred__1/i__carry_n_3 ;
  wire \rgb_led[0]_INST_0_i_1_n_0 ;
  wire \rgb_led[0]_INST_0_i_2_n_0 ;
  wire \rgb_led[0]_INST_0_i_3_n_0 ;
  wire \rgb_led[0]_INST_0_i_4_n_0 ;
  wire \rgb_led[1]_INST_0_i_1_n_0 ;
  wire \rgb_led[1]_INST_0_i_2_n_0 ;
  wire \rgb_led[1]_INST_0_i_3_n_0 ;
  wire \rgb_led[2]_INST_0_i_1_n_0 ;
  wire \rgb_led[2]_INST_0_i_2_n_0 ;
  wire \rgb_led[2]_INST_0_i_3_n_0 ;
  wire \segment[0]_i_1_n_0 ;
  wire \segment[1]_i_1_n_0 ;
  wire \segment_reg_n_0_[0] ;
  wire \segment_reg_n_0_[1] ;
  wire \value_b[0]_i_1_n_0 ;
  wire \value_b[7]_i_2_n_0 ;
  wire [7:0]value_b_reg;
  wire \value_g[0]_i_1_n_0 ;
  wire \value_g[7]_i_2_n_0 ;
  wire [7:0]value_g_reg;
  wire \value_r[0]_i_1_n_0 ;
  wire \value_r[7]_i_2_n_0 ;
  wire [7:0]value_r_reg;
  wire [3:0]NLW_fade_timer0_carry__3_CO_UNCONNECTED;
  wire [3:1]NLW_fade_timer0_carry__3_O_UNCONNECTED;
  wire [3:0]NLW_rgb_led2_carry_O_UNCONNECTED;
  wire [3:0]\NLW_rgb_led2_inferred__0/i__carry_O_UNCONNECTED ;
  wire [3:0]\NLW_rgb_led2_inferred__1/i__carry_O_UNCONNECTED ;

  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \blend[0]_i_1 
       (.I0(\blend_reg_n_0_[0] ),
        .O(\blend[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \blend[1]_i_1 
       (.I0(\rgb_led[0]_INST_0_i_1_n_0 ),
        .I1(\blend_reg_n_0_[1] ),
        .I2(\blend_reg_n_0_[0] ),
        .O(\blend[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h2888)) 
    \blend[2]_i_1 
       (.I0(\rgb_led[0]_INST_0_i_1_n_0 ),
        .I1(\blend_reg_n_0_[2] ),
        .I2(\blend_reg_n_0_[0] ),
        .I3(\blend_reg_n_0_[1] ),
        .O(\blend[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h28888888)) 
    \blend[3]_i_1 
       (.I0(\rgb_led[0]_INST_0_i_1_n_0 ),
        .I1(\blend_reg_n_0_[3] ),
        .I2(\blend_reg_n_0_[2] ),
        .I3(\blend_reg_n_0_[1] ),
        .I4(\blend_reg_n_0_[0] ),
        .O(\blend[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h2888888888888888)) 
    \blend[4]_i_1 
       (.I0(\rgb_led[0]_INST_0_i_1_n_0 ),
        .I1(\blend_reg_n_0_[4] ),
        .I2(\blend_reg_n_0_[3] ),
        .I3(\blend_reg_n_0_[2] ),
        .I4(\blend_reg_n_0_[1] ),
        .I5(\blend_reg_n_0_[0] ),
        .O(\blend[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h7FFF8000FFFF0000)) 
    \blend[5]_i_1 
       (.I0(\blend_reg_n_0_[3] ),
        .I1(\blend_reg_n_0_[2] ),
        .I2(\blend_reg_n_0_[1] ),
        .I3(\blend_reg_n_0_[0] ),
        .I4(\blend_reg_n_0_[5] ),
        .I5(\blend_reg_n_0_[4] ),
        .O(\blend[5]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \blend[6]_i_1 
       (.I0(\blend_reg_n_0_[6] ),
        .I1(\rgb_led[0]_INST_0_i_3_n_0 ),
        .O(\blend[6]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \blend[7]_i_1 
       (.I0(\fade_timer[17]_i_3_n_0 ),
        .O(blend));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hA6)) 
    \blend[7]_i_2 
       (.I0(\blend_reg_n_0_[7] ),
        .I1(\blend_reg_n_0_[6] ),
        .I2(\rgb_led[0]_INST_0_i_3_n_0 ),
        .O(\blend[7]_i_2_n_0 ));
  FDCE \blend_reg[0] 
       (.C(clk),
        .CE(blend),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(\blend[0]_i_1_n_0 ),
        .Q(\blend_reg_n_0_[0] ));
  FDCE \blend_reg[1] 
       (.C(clk),
        .CE(blend),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(\blend[1]_i_1_n_0 ),
        .Q(\blend_reg_n_0_[1] ));
  FDCE \blend_reg[2] 
       (.C(clk),
        .CE(blend),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(\blend[2]_i_1_n_0 ),
        .Q(\blend_reg_n_0_[2] ));
  FDCE \blend_reg[3] 
       (.C(clk),
        .CE(blend),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(\blend[3]_i_1_n_0 ),
        .Q(\blend_reg_n_0_[3] ));
  FDCE \blend_reg[4] 
       (.C(clk),
        .CE(blend),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(\blend[4]_i_1_n_0 ),
        .Q(\blend_reg_n_0_[4] ));
  FDCE \blend_reg[5] 
       (.C(clk),
        .CE(blend),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(\blend[5]_i_1_n_0 ),
        .Q(\blend_reg_n_0_[5] ));
  FDCE \blend_reg[6] 
       (.C(clk),
        .CE(blend),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(\blend[6]_i_1_n_0 ),
        .Q(\blend_reg_n_0_[6] ));
  FDCE \blend_reg[7] 
       (.C(clk),
        .CE(blend),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(\blend[7]_i_2_n_0 ),
        .Q(\blend_reg_n_0_[7] ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 fade_timer0_carry
       (.CI(1'b0),
        .CO({fade_timer0_carry_n_0,fade_timer0_carry_n_1,fade_timer0_carry_n_2,fade_timer0_carry_n_3}),
        .CYINIT(fade_timer[0]),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[4:1]),
        .S(fade_timer[4:1]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 fade_timer0_carry__0
       (.CI(fade_timer0_carry_n_0),
        .CO({fade_timer0_carry__0_n_0,fade_timer0_carry__0_n_1,fade_timer0_carry__0_n_2,fade_timer0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[8:5]),
        .S(fade_timer[8:5]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 fade_timer0_carry__1
       (.CI(fade_timer0_carry__0_n_0),
        .CO({fade_timer0_carry__1_n_0,fade_timer0_carry__1_n_1,fade_timer0_carry__1_n_2,fade_timer0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[12:9]),
        .S(fade_timer[12:9]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 fade_timer0_carry__2
       (.CI(fade_timer0_carry__1_n_0),
        .CO({fade_timer0_carry__2_n_0,fade_timer0_carry__2_n_1,fade_timer0_carry__2_n_2,fade_timer0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[16:13]),
        .S(fade_timer[16:13]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 fade_timer0_carry__3
       (.CI(fade_timer0_carry__2_n_0),
        .CO(NLW_fade_timer0_carry__3_CO_UNCONNECTED[3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_fade_timer0_carry__3_O_UNCONNECTED[3:1],data0[17]}),
        .S({1'b0,1'b0,1'b0,fade_timer[17]}));
  LUT1 #(
    .INIT(2'h1)) 
    \fade_timer[0]_i_1 
       (.I0(fade_timer[0]),
        .O(fade_timer_0[0]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \fade_timer[10]_i_1 
       (.I0(\fade_timer[17]_i_3_n_0 ),
        .I1(data0[10]),
        .O(fade_timer_0[10]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \fade_timer[11]_i_1 
       (.I0(\fade_timer[17]_i_3_n_0 ),
        .I1(data0[11]),
        .O(fade_timer_0[11]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \fade_timer[12]_i_1 
       (.I0(\fade_timer[17]_i_3_n_0 ),
        .I1(data0[12]),
        .O(fade_timer_0[12]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \fade_timer[13]_i_1 
       (.I0(\fade_timer[17]_i_3_n_0 ),
        .I1(data0[13]),
        .O(fade_timer_0[13]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \fade_timer[14]_i_1 
       (.I0(\fade_timer[17]_i_3_n_0 ),
        .I1(data0[14]),
        .O(fade_timer_0[14]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \fade_timer[15]_i_1 
       (.I0(\fade_timer[17]_i_3_n_0 ),
        .I1(data0[15]),
        .O(fade_timer_0[15]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \fade_timer[16]_i_1 
       (.I0(\fade_timer[17]_i_3_n_0 ),
        .I1(data0[16]),
        .O(fade_timer_0[16]));
  LUT2 #(
    .INIT(4'h8)) 
    \fade_timer[17]_i_1 
       (.I0(\fade_timer[17]_i_3_n_0 ),
        .I1(data0[17]),
        .O(fade_timer_0[17]));
  LUT1 #(
    .INIT(2'h1)) 
    \fade_timer[17]_i_2 
       (.I0(reset_n),
        .O(\fade_timer[17]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \fade_timer[17]_i_3 
       (.I0(\fade_timer[17]_i_4_n_0 ),
        .I1(\fade_timer[17]_i_5_n_0 ),
        .I2(\fade_timer[17]_i_6_n_0 ),
        .I3(\fade_timer[17]_i_7_n_0 ),
        .O(\fade_timer[17]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hFFF7)) 
    \fade_timer[17]_i_4 
       (.I0(fade_timer[3]),
        .I1(fade_timer[2]),
        .I2(fade_timer[5]),
        .I3(fade_timer[4]),
        .O(\fade_timer[17]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    \fade_timer[17]_i_5 
       (.I0(fade_timer[16]),
        .I1(fade_timer[17]),
        .I2(fade_timer[14]),
        .I3(fade_timer[15]),
        .I4(fade_timer[1]),
        .I5(fade_timer[0]),
        .O(\fade_timer[17]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'hFFEF)) 
    \fade_timer[17]_i_6 
       (.I0(fade_timer[11]),
        .I1(fade_timer[10]),
        .I2(fade_timer[12]),
        .I3(fade_timer[13]),
        .O(\fade_timer[17]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'hFFFD)) 
    \fade_timer[17]_i_7 
       (.I0(fade_timer[7]),
        .I1(fade_timer[6]),
        .I2(fade_timer[9]),
        .I3(fade_timer[8]),
        .O(\fade_timer[17]_i_7_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \fade_timer[1]_i_1 
       (.I0(\fade_timer[17]_i_3_n_0 ),
        .I1(data0[1]),
        .O(fade_timer_0[1]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \fade_timer[2]_i_1 
       (.I0(\fade_timer[17]_i_3_n_0 ),
        .I1(data0[2]),
        .O(fade_timer_0[2]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \fade_timer[3]_i_1 
       (.I0(\fade_timer[17]_i_3_n_0 ),
        .I1(data0[3]),
        .O(fade_timer_0[3]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \fade_timer[4]_i_1 
       (.I0(\fade_timer[17]_i_3_n_0 ),
        .I1(data0[4]),
        .O(fade_timer_0[4]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \fade_timer[5]_i_1 
       (.I0(\fade_timer[17]_i_3_n_0 ),
        .I1(data0[5]),
        .O(fade_timer_0[5]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \fade_timer[6]_i_1 
       (.I0(\fade_timer[17]_i_3_n_0 ),
        .I1(data0[6]),
        .O(fade_timer_0[6]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \fade_timer[7]_i_1 
       (.I0(\fade_timer[17]_i_3_n_0 ),
        .I1(data0[7]),
        .O(fade_timer_0[7]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \fade_timer[8]_i_1 
       (.I0(\fade_timer[17]_i_3_n_0 ),
        .I1(data0[8]),
        .O(fade_timer_0[8]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \fade_timer[9]_i_1 
       (.I0(\fade_timer[17]_i_3_n_0 ),
        .I1(data0[9]),
        .O(fade_timer_0[9]));
  FDCE \fade_timer_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(fade_timer_0[0]),
        .Q(fade_timer[0]));
  FDCE \fade_timer_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(fade_timer_0[10]),
        .Q(fade_timer[10]));
  FDCE \fade_timer_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(fade_timer_0[11]),
        .Q(fade_timer[11]));
  FDCE \fade_timer_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(fade_timer_0[12]),
        .Q(fade_timer[12]));
  FDCE \fade_timer_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(fade_timer_0[13]),
        .Q(fade_timer[13]));
  FDCE \fade_timer_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(fade_timer_0[14]),
        .Q(fade_timer[14]));
  FDCE \fade_timer_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(fade_timer_0[15]),
        .Q(fade_timer[15]));
  FDCE \fade_timer_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(fade_timer_0[16]),
        .Q(fade_timer[16]));
  FDCE \fade_timer_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(fade_timer_0[17]),
        .Q(fade_timer[17]));
  FDCE \fade_timer_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(fade_timer_0[1]),
        .Q(fade_timer[1]));
  FDCE \fade_timer_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(fade_timer_0[2]),
        .Q(fade_timer[2]));
  FDCE \fade_timer_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(fade_timer_0[3]),
        .Q(fade_timer[3]));
  FDCE \fade_timer_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(fade_timer_0[4]),
        .Q(fade_timer[4]));
  FDCE \fade_timer_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(fade_timer_0[5]),
        .Q(fade_timer[5]));
  FDCE \fade_timer_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(fade_timer_0[6]),
        .Q(fade_timer[6]));
  FDCE \fade_timer_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(fade_timer_0[7]),
        .Q(fade_timer[7]));
  FDCE \fade_timer_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(fade_timer_0[8]),
        .Q(fade_timer[8]));
  FDCE \fade_timer_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(fade_timer_0[9]),
        .Q(fade_timer[9]));
  LUT6 #(
    .INIT(64'h000000000627064E)) 
    i__carry_i_1
       (.I0(\blend_reg_n_0_[7] ),
        .I1(\segment_reg_n_0_[0] ),
        .I2(value_g_reg[7]),
        .I3(value_g_reg[6]),
        .I4(\blend_reg_n_0_[6] ),
        .I5(\segment_reg_n_0_[1] ),
        .O(i__carry_i_1_n_0));
  LUT6 #(
    .INIT(64'h00000000098D091B)) 
    i__carry_i_1__0
       (.I0(\blend_reg_n_0_[7] ),
        .I1(\segment_reg_n_0_[1] ),
        .I2(value_r_reg[7]),
        .I3(value_r_reg[6]),
        .I4(\blend_reg_n_0_[6] ),
        .I5(\segment_reg_n_0_[0] ),
        .O(i__carry_i_1__0_n_0));
  LUT6 #(
    .INIT(64'h000000000627064E)) 
    i__carry_i_2
       (.I0(\blend_reg_n_0_[5] ),
        .I1(\segment_reg_n_0_[0] ),
        .I2(value_g_reg[5]),
        .I3(value_g_reg[4]),
        .I4(\blend_reg_n_0_[4] ),
        .I5(\segment_reg_n_0_[1] ),
        .O(i__carry_i_2_n_0));
  LUT6 #(
    .INIT(64'h00000000098D091B)) 
    i__carry_i_2__0
       (.I0(\blend_reg_n_0_[5] ),
        .I1(\segment_reg_n_0_[1] ),
        .I2(value_r_reg[5]),
        .I3(value_r_reg[4]),
        .I4(\blend_reg_n_0_[4] ),
        .I5(\segment_reg_n_0_[0] ),
        .O(i__carry_i_2__0_n_0));
  LUT6 #(
    .INIT(64'h000000000627064E)) 
    i__carry_i_3
       (.I0(\blend_reg_n_0_[3] ),
        .I1(\segment_reg_n_0_[0] ),
        .I2(value_g_reg[3]),
        .I3(value_g_reg[2]),
        .I4(\blend_reg_n_0_[2] ),
        .I5(\segment_reg_n_0_[1] ),
        .O(i__carry_i_3_n_0));
  LUT6 #(
    .INIT(64'h00000000098D091B)) 
    i__carry_i_3__0
       (.I0(\blend_reg_n_0_[3] ),
        .I1(\segment_reg_n_0_[1] ),
        .I2(value_r_reg[3]),
        .I3(value_r_reg[2]),
        .I4(\blend_reg_n_0_[2] ),
        .I5(\segment_reg_n_0_[0] ),
        .O(i__carry_i_3__0_n_0));
  LUT6 #(
    .INIT(64'h0000021000001FF2)) 
    i__carry_i_4
       (.I0(\blend_reg_n_0_[0] ),
        .I1(value_g_reg[0]),
        .I2(\segment_reg_n_0_[0] ),
        .I3(\blend_reg_n_0_[1] ),
        .I4(\segment_reg_n_0_[1] ),
        .I5(value_g_reg[1]),
        .O(i__carry_i_4_n_0));
  LUT6 #(
    .INIT(64'h000020010000F12F)) 
    i__carry_i_4__0
       (.I0(\blend_reg_n_0_[0] ),
        .I1(value_r_reg[0]),
        .I2(\segment_reg_n_0_[1] ),
        .I3(\blend_reg_n_0_[1] ),
        .I4(\segment_reg_n_0_[0] ),
        .I5(value_r_reg[1]),
        .O(i__carry_i_4__0_n_0));
  LUT6 #(
    .INIT(64'h001E210C120C002D)) 
    i__carry_i_5
       (.I0(\blend_reg_n_0_[6] ),
        .I1(\segment_reg_n_0_[1] ),
        .I2(value_g_reg[6]),
        .I3(value_g_reg[7]),
        .I4(\segment_reg_n_0_[0] ),
        .I5(\blend_reg_n_0_[7] ),
        .O(i__carry_i_5_n_0));
  LUT6 #(
    .INIT(64'h210C001E002D120C)) 
    i__carry_i_5__0
       (.I0(\blend_reg_n_0_[6] ),
        .I1(\segment_reg_n_0_[0] ),
        .I2(value_r_reg[6]),
        .I3(value_r_reg[7]),
        .I4(\segment_reg_n_0_[1] ),
        .I5(\blend_reg_n_0_[7] ),
        .O(i__carry_i_5__0_n_0));
  LUT6 #(
    .INIT(64'h001E210C120C002D)) 
    i__carry_i_6
       (.I0(\blend_reg_n_0_[4] ),
        .I1(\segment_reg_n_0_[1] ),
        .I2(value_g_reg[4]),
        .I3(value_g_reg[5]),
        .I4(\segment_reg_n_0_[0] ),
        .I5(\blend_reg_n_0_[5] ),
        .O(i__carry_i_6_n_0));
  LUT6 #(
    .INIT(64'h210C001E002D120C)) 
    i__carry_i_6__0
       (.I0(\blend_reg_n_0_[4] ),
        .I1(\segment_reg_n_0_[0] ),
        .I2(value_r_reg[4]),
        .I3(value_r_reg[5]),
        .I4(\segment_reg_n_0_[1] ),
        .I5(\blend_reg_n_0_[5] ),
        .O(i__carry_i_6__0_n_0));
  LUT6 #(
    .INIT(64'h1112118411481121)) 
    i__carry_i_7
       (.I0(value_g_reg[2]),
        .I1(value_g_reg[3]),
        .I2(\blend_reg_n_0_[2] ),
        .I3(\segment_reg_n_0_[1] ),
        .I4(\segment_reg_n_0_[0] ),
        .I5(\blend_reg_n_0_[3] ),
        .O(i__carry_i_7_n_0));
  LUT6 #(
    .INIT(64'h1184111211211148)) 
    i__carry_i_7__0
       (.I0(value_r_reg[2]),
        .I1(value_r_reg[3]),
        .I2(\blend_reg_n_0_[2] ),
        .I3(\segment_reg_n_0_[0] ),
        .I4(\segment_reg_n_0_[1] ),
        .I5(\blend_reg_n_0_[3] ),
        .O(i__carry_i_7__0_n_0));
  LUT6 #(
    .INIT(64'h0306039003600309)) 
    i__carry_i_8
       (.I0(\blend_reg_n_0_[1] ),
        .I1(value_g_reg[1]),
        .I2(value_g_reg[0]),
        .I3(\segment_reg_n_0_[1] ),
        .I4(\segment_reg_n_0_[0] ),
        .I5(\blend_reg_n_0_[0] ),
        .O(i__carry_i_8_n_0));
  LUT6 #(
    .INIT(64'h0390030603090360)) 
    i__carry_i_8__0
       (.I0(\blend_reg_n_0_[1] ),
        .I1(value_r_reg[1]),
        .I2(value_r_reg[0]),
        .I3(\segment_reg_n_0_[0] ),
        .I4(\segment_reg_n_0_[1] ),
        .I5(\blend_reg_n_0_[0] ),
        .O(i__carry_i_8__0_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 rgb_led2_carry
       (.CI(1'b0),
        .CO({rgb_led2,rgb_led2_carry_n_1,rgb_led2_carry_n_2,rgb_led2_carry_n_3}),
        .CYINIT(1'b0),
        .DI({rgb_led2_carry_i_1_n_0,rgb_led2_carry_i_2_n_0,rgb_led2_carry_i_3_n_0,rgb_led2_carry_i_4_n_0}),
        .O(NLW_rgb_led2_carry_O_UNCONNECTED[3:0]),
        .S({rgb_led2_carry_i_5_n_0,rgb_led2_carry_i_6_n_0,rgb_led2_carry_i_7_n_0,rgb_led2_carry_i_8_n_0}));
  LUT6 #(
    .INIT(64'h0700031001300070)) 
    rgb_led2_carry_i_1
       (.I0(value_b_reg[6]),
        .I1(value_b_reg[7]),
        .I2(\segment_reg_n_0_[1] ),
        .I3(\segment_reg_n_0_[0] ),
        .I4(\blend_reg_n_0_[6] ),
        .I5(\blend_reg_n_0_[7] ),
        .O(rgb_led2_carry_i_1_n_0));
  LUT6 #(
    .INIT(64'h0700031001300070)) 
    rgb_led2_carry_i_2
       (.I0(value_b_reg[4]),
        .I1(value_b_reg[5]),
        .I2(\segment_reg_n_0_[1] ),
        .I3(\segment_reg_n_0_[0] ),
        .I4(\blend_reg_n_0_[4] ),
        .I5(\blend_reg_n_0_[5] ),
        .O(rgb_led2_carry_i_2_n_0));
  LUT6 #(
    .INIT(64'h0700031001300070)) 
    rgb_led2_carry_i_3
       (.I0(value_b_reg[2]),
        .I1(value_b_reg[3]),
        .I2(\segment_reg_n_0_[1] ),
        .I3(\segment_reg_n_0_[0] ),
        .I4(\blend_reg_n_0_[2] ),
        .I5(\blend_reg_n_0_[3] ),
        .O(rgb_led2_carry_i_3_n_0));
  LUT6 #(
    .INIT(64'h0700031001300070)) 
    rgb_led2_carry_i_4
       (.I0(value_b_reg[0]),
        .I1(value_b_reg[1]),
        .I2(\segment_reg_n_0_[1] ),
        .I3(\segment_reg_n_0_[0] ),
        .I4(\blend_reg_n_0_[0] ),
        .I5(\blend_reg_n_0_[1] ),
        .O(rgb_led2_carry_i_4_n_0));
  LUT6 #(
    .INIT(64'h018004200240F81F)) 
    rgb_led2_carry_i_5
       (.I0(\blend_reg_n_0_[7] ),
        .I1(\blend_reg_n_0_[6] ),
        .I2(\segment_reg_n_0_[0] ),
        .I3(\segment_reg_n_0_[1] ),
        .I4(value_b_reg[6]),
        .I5(value_b_reg[7]),
        .O(rgb_led2_carry_i_5_n_0));
  LUT6 #(
    .INIT(64'h018004200240F81F)) 
    rgb_led2_carry_i_6
       (.I0(\blend_reg_n_0_[5] ),
        .I1(\blend_reg_n_0_[4] ),
        .I2(\segment_reg_n_0_[0] ),
        .I3(\segment_reg_n_0_[1] ),
        .I4(value_b_reg[4]),
        .I5(value_b_reg[5]),
        .O(rgb_led2_carry_i_6_n_0));
  LUT6 #(
    .INIT(64'h1811124114211181)) 
    rgb_led2_carry_i_7
       (.I0(value_b_reg[3]),
        .I1(value_b_reg[2]),
        .I2(\segment_reg_n_0_[1] ),
        .I3(\segment_reg_n_0_[0] ),
        .I4(\blend_reg_n_0_[2] ),
        .I5(\blend_reg_n_0_[3] ),
        .O(rgb_led2_carry_i_7_n_0));
  LUT6 #(
    .INIT(64'h1811124114211181)) 
    rgb_led2_carry_i_8
       (.I0(value_b_reg[1]),
        .I1(value_b_reg[0]),
        .I2(\segment_reg_n_0_[1] ),
        .I3(\segment_reg_n_0_[0] ),
        .I4(\blend_reg_n_0_[0] ),
        .I5(\blend_reg_n_0_[1] ),
        .O(rgb_led2_carry_i_8_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \rgb_led2_inferred__0/i__carry 
       (.CI(1'b0),
        .CO({rgb_led21_in,\rgb_led2_inferred__0/i__carry_n_1 ,\rgb_led2_inferred__0/i__carry_n_2 ,\rgb_led2_inferred__0/i__carry_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry_i_1_n_0,i__carry_i_2_n_0,i__carry_i_3_n_0,i__carry_i_4_n_0}),
        .O(\NLW_rgb_led2_inferred__0/i__carry_O_UNCONNECTED [3:0]),
        .S({i__carry_i_5_n_0,i__carry_i_6_n_0,i__carry_i_7_n_0,i__carry_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \rgb_led2_inferred__1/i__carry 
       (.CI(1'b0),
        .CO({rgb_led24_in,\rgb_led2_inferred__1/i__carry_n_1 ,\rgb_led2_inferred__1/i__carry_n_2 ,\rgb_led2_inferred__1/i__carry_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry_i_1__0_n_0,i__carry_i_2__0_n_0,i__carry_i_3__0_n_0,i__carry_i_4__0_n_0}),
        .O(\NLW_rgb_led2_inferred__1/i__carry_O_UNCONNECTED [3:0]),
        .S({i__carry_i_5__0_n_0,i__carry_i_6__0_n_0,i__carry_i_7__0_n_0,i__carry_i_8__0_n_0}));
  LUT6 #(
    .INIT(64'hFFFFFF10FF00FF00)) 
    \rgb_led[0]_INST_0 
       (.I0(\rgb_led[0]_INST_0_i_1_n_0 ),
        .I1(\segment_reg_n_0_[1] ),
        .I2(\segment_reg_n_0_[0] ),
        .I3(\rgb_led[0]_INST_0_i_2_n_0 ),
        .I4(rgb_led2),
        .I5(reset_n),
        .O(rgb_led[0]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'hBF)) 
    \rgb_led[0]_INST_0_i_1 
       (.I0(\rgb_led[0]_INST_0_i_3_n_0 ),
        .I1(\blend_reg_n_0_[7] ),
        .I2(\blend_reg_n_0_[6] ),
        .O(\rgb_led[0]_INST_0_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0004000000000000)) 
    \rgb_led[0]_INST_0_i_2 
       (.I0(\segment_reg_n_0_[0] ),
        .I1(\segment_reg_n_0_[1] ),
        .I2(\blend_reg_n_0_[1] ),
        .I3(\blend_reg_n_0_[0] ),
        .I4(reset_n),
        .I5(\rgb_led[0]_INST_0_i_4_n_0 ),
        .O(\rgb_led[0]_INST_0_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    \rgb_led[0]_INST_0_i_3 
       (.I0(\blend_reg_n_0_[0] ),
        .I1(\blend_reg_n_0_[1] ),
        .I2(\blend_reg_n_0_[2] ),
        .I3(\blend_reg_n_0_[3] ),
        .I4(\blend_reg_n_0_[5] ),
        .I5(\blend_reg_n_0_[4] ),
        .O(\rgb_led[0]_INST_0_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \rgb_led[0]_INST_0_i_4 
       (.I0(\blend_reg_n_0_[4] ),
        .I1(\blend_reg_n_0_[5] ),
        .I2(\blend_reg_n_0_[2] ),
        .I3(\blend_reg_n_0_[3] ),
        .I4(\blend_reg_n_0_[7] ),
        .I5(\blend_reg_n_0_[6] ),
        .O(\rgb_led[0]_INST_0_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAEEA0000AAAA0000)) 
    \rgb_led[1]_INST_0 
       (.I0(rgb_led21_in),
        .I1(\rgb_led[1]_INST_0_i_1_n_0 ),
        .I2(\segment_reg_n_0_[0] ),
        .I3(\blend_reg_n_0_[1] ),
        .I4(reset_n),
        .I5(\rgb_led[1]_INST_0_i_2_n_0 ),
        .O(rgb_led[1]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'h2008)) 
    \rgb_led[1]_INST_0_i_1 
       (.I0(\rgb_led[1]_INST_0_i_3_n_0 ),
        .I1(\segment_reg_n_0_[0] ),
        .I2(\blend_reg_n_0_[7] ),
        .I3(\blend_reg_n_0_[6] ),
        .O(\rgb_led[1]_INST_0_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'h06)) 
    \rgb_led[1]_INST_0_i_2 
       (.I0(\blend_reg_n_0_[0] ),
        .I1(\segment_reg_n_0_[0] ),
        .I2(\segment_reg_n_0_[1] ),
        .O(\rgb_led[1]_INST_0_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h08000010)) 
    \rgb_led[1]_INST_0_i_3 
       (.I0(\blend_reg_n_0_[3] ),
        .I1(\blend_reg_n_0_[2] ),
        .I2(\segment_reg_n_0_[0] ),
        .I3(\blend_reg_n_0_[5] ),
        .I4(\blend_reg_n_0_[4] ),
        .O(\rgb_led[1]_INST_0_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hEAAE0000AAAA0000)) 
    \rgb_led[2]_INST_0 
       (.I0(rgb_led24_in),
        .I1(\rgb_led[2]_INST_0_i_1_n_0 ),
        .I2(\segment_reg_n_0_[1] ),
        .I3(\blend_reg_n_0_[1] ),
        .I4(reset_n),
        .I5(\rgb_led[2]_INST_0_i_2_n_0 ),
        .O(rgb_led[2]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT4 #(
    .INIT(16'h8002)) 
    \rgb_led[2]_INST_0_i_1 
       (.I0(\rgb_led[2]_INST_0_i_3_n_0 ),
        .I1(\segment_reg_n_0_[1] ),
        .I2(\blend_reg_n_0_[7] ),
        .I3(\blend_reg_n_0_[6] ),
        .O(\rgb_led[2]_INST_0_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'h09)) 
    \rgb_led[2]_INST_0_i_2 
       (.I0(\blend_reg_n_0_[0] ),
        .I1(\segment_reg_n_0_[1] ),
        .I2(\segment_reg_n_0_[0] ),
        .O(\rgb_led[2]_INST_0_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h80000001)) 
    \rgb_led[2]_INST_0_i_3 
       (.I0(\blend_reg_n_0_[3] ),
        .I1(\blend_reg_n_0_[2] ),
        .I2(\segment_reg_n_0_[1] ),
        .I3(\blend_reg_n_0_[5] ),
        .I4(\blend_reg_n_0_[4] ),
        .O(\rgb_led[2]_INST_0_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'hFC01)) 
    \segment[0]_i_1 
       (.I0(\segment_reg_n_0_[1] ),
        .I1(\rgb_led[0]_INST_0_i_1_n_0 ),
        .I2(\fade_timer[17]_i_3_n_0 ),
        .I3(\segment_reg_n_0_[0] ),
        .O(\segment[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'hFC02)) 
    \segment[1]_i_1 
       (.I0(\segment_reg_n_0_[0] ),
        .I1(\rgb_led[0]_INST_0_i_1_n_0 ),
        .I2(\fade_timer[17]_i_3_n_0 ),
        .I3(\segment_reg_n_0_[1] ),
        .O(\segment[1]_i_1_n_0 ));
  FDCE \segment_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(\segment[0]_i_1_n_0 ),
        .Q(\segment_reg_n_0_[0] ));
  FDCE \segment_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(\segment[1]_i_1_n_0 ),
        .Q(\segment_reg_n_0_[1] ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \value_b[0]_i_1 
       (.I0(value_b_reg[0]),
        .O(\value_b[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \value_b[1]_i_1 
       (.I0(value_b_reg[0]),
        .I1(value_b_reg[1]),
        .O(p_0_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \value_b[2]_i_1 
       (.I0(value_b_reg[1]),
        .I1(value_b_reg[0]),
        .I2(value_b_reg[2]),
        .O(p_0_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \value_b[3]_i_1 
       (.I0(value_b_reg[2]),
        .I1(value_b_reg[0]),
        .I2(value_b_reg[1]),
        .I3(value_b_reg[3]),
        .O(p_0_in[3]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \value_b[4]_i_1 
       (.I0(value_b_reg[0]),
        .I1(value_b_reg[1]),
        .I2(value_b_reg[2]),
        .I3(value_b_reg[3]),
        .I4(value_b_reg[4]),
        .O(p_0_in[4]));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \value_b[5]_i_1 
       (.I0(value_b_reg[4]),
        .I1(value_b_reg[3]),
        .I2(value_b_reg[2]),
        .I3(value_b_reg[1]),
        .I4(value_b_reg[0]),
        .I5(value_b_reg[5]),
        .O(p_0_in[5]));
  LUT4 #(
    .INIT(16'h7F80)) 
    \value_b[6]_i_1 
       (.I0(\value_b[7]_i_2_n_0 ),
        .I1(value_b_reg[4]),
        .I2(value_b_reg[5]),
        .I3(value_b_reg[6]),
        .O(p_0_in[6]));
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \value_b[7]_i_1 
       (.I0(\value_b[7]_i_2_n_0 ),
        .I1(value_b_reg[6]),
        .I2(value_b_reg[5]),
        .I3(value_b_reg[4]),
        .I4(value_b_reg[7]),
        .O(p_0_in[7]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \value_b[7]_i_2 
       (.I0(value_b_reg[3]),
        .I1(value_b_reg[2]),
        .I2(value_b_reg[1]),
        .I3(value_b_reg[0]),
        .O(\value_b[7]_i_2_n_0 ));
  FDCE \value_b_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(\value_b[0]_i_1_n_0 ),
        .Q(value_b_reg[0]));
  FDPE \value_b_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in[1]),
        .PRE(\fade_timer[17]_i_2_n_0 ),
        .Q(value_b_reg[1]));
  FDCE \value_b_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(p_0_in[2]),
        .Q(value_b_reg[2]));
  FDPE \value_b_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in[3]),
        .PRE(\fade_timer[17]_i_2_n_0 ),
        .Q(value_b_reg[3]));
  FDCE \value_b_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(p_0_in[4]),
        .Q(value_b_reg[4]));
  FDPE \value_b_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in[5]),
        .PRE(\fade_timer[17]_i_2_n_0 ),
        .Q(value_b_reg[5]));
  FDCE \value_b_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(p_0_in[6]),
        .Q(value_b_reg[6]));
  FDPE \value_b_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in[7]),
        .PRE(\fade_timer[17]_i_2_n_0 ),
        .Q(value_b_reg[7]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \value_g[0]_i_1 
       (.I0(value_g_reg[0]),
        .O(\value_g[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \value_g[1]_i_1 
       (.I0(value_g_reg[0]),
        .I1(value_g_reg[1]),
        .O(p_0_in__0[1]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \value_g[2]_i_1 
       (.I0(value_g_reg[1]),
        .I1(value_g_reg[0]),
        .I2(value_g_reg[2]),
        .O(p_0_in__0[2]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \value_g[3]_i_1 
       (.I0(value_g_reg[2]),
        .I1(value_g_reg[0]),
        .I2(value_g_reg[1]),
        .I3(value_g_reg[3]),
        .O(p_0_in__0[3]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \value_g[4]_i_1 
       (.I0(value_g_reg[0]),
        .I1(value_g_reg[1]),
        .I2(value_g_reg[2]),
        .I3(value_g_reg[3]),
        .I4(value_g_reg[4]),
        .O(p_0_in__0[4]));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \value_g[5]_i_1 
       (.I0(value_g_reg[4]),
        .I1(value_g_reg[3]),
        .I2(value_g_reg[2]),
        .I3(value_g_reg[1]),
        .I4(value_g_reg[0]),
        .I5(value_g_reg[5]),
        .O(p_0_in__0[5]));
  LUT4 #(
    .INIT(16'h7F80)) 
    \value_g[6]_i_1 
       (.I0(\value_g[7]_i_2_n_0 ),
        .I1(value_g_reg[4]),
        .I2(value_g_reg[5]),
        .I3(value_g_reg[6]),
        .O(p_0_in__0[6]));
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \value_g[7]_i_1 
       (.I0(\value_g[7]_i_2_n_0 ),
        .I1(value_g_reg[6]),
        .I2(value_g_reg[5]),
        .I3(value_g_reg[4]),
        .I4(value_g_reg[7]),
        .O(p_0_in__0[7]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \value_g[7]_i_2 
       (.I0(value_g_reg[3]),
        .I1(value_g_reg[2]),
        .I2(value_g_reg[1]),
        .I3(value_g_reg[0]),
        .O(\value_g[7]_i_2_n_0 ));
  FDPE \value_g_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\value_g[0]_i_1_n_0 ),
        .PRE(\fade_timer[17]_i_2_n_0 ),
        .Q(value_g_reg[0]));
  FDCE \value_g_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(p_0_in__0[1]),
        .Q(value_g_reg[1]));
  FDPE \value_g_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in__0[2]),
        .PRE(\fade_timer[17]_i_2_n_0 ),
        .Q(value_g_reg[2]));
  FDCE \value_g_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(p_0_in__0[3]),
        .Q(value_g_reg[3]));
  FDPE \value_g_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in__0[4]),
        .PRE(\fade_timer[17]_i_2_n_0 ),
        .Q(value_g_reg[4]));
  FDCE \value_g_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(p_0_in__0[5]),
        .Q(value_g_reg[5]));
  FDPE \value_g_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in__0[6]),
        .PRE(\fade_timer[17]_i_2_n_0 ),
        .Q(value_g_reg[6]));
  FDCE \value_g_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(p_0_in__0[7]),
        .Q(value_g_reg[7]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \value_r[0]_i_1 
       (.I0(value_r_reg[0]),
        .O(\value_r[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \value_r[1]_i_1 
       (.I0(value_r_reg[0]),
        .I1(value_r_reg[1]),
        .O(p_0_in__1[1]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \value_r[2]_i_1 
       (.I0(value_r_reg[1]),
        .I1(value_r_reg[0]),
        .I2(value_r_reg[2]),
        .O(p_0_in__1[2]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \value_r[3]_i_1 
       (.I0(value_r_reg[2]),
        .I1(value_r_reg[0]),
        .I2(value_r_reg[1]),
        .I3(value_r_reg[3]),
        .O(p_0_in__1[3]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \value_r[4]_i_1 
       (.I0(value_r_reg[0]),
        .I1(value_r_reg[1]),
        .I2(value_r_reg[2]),
        .I3(value_r_reg[3]),
        .I4(value_r_reg[4]),
        .O(p_0_in__1[4]));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \value_r[5]_i_1 
       (.I0(value_r_reg[4]),
        .I1(value_r_reg[3]),
        .I2(value_r_reg[2]),
        .I3(value_r_reg[1]),
        .I4(value_r_reg[0]),
        .I5(value_r_reg[5]),
        .O(p_0_in__1[5]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \value_r[6]_i_1 
       (.I0(\value_r[7]_i_2_n_0 ),
        .I1(value_r_reg[4]),
        .I2(value_r_reg[5]),
        .I3(value_r_reg[6]),
        .O(p_0_in__1[6]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \value_r[7]_i_1 
       (.I0(\value_r[7]_i_2_n_0 ),
        .I1(value_r_reg[6]),
        .I2(value_r_reg[5]),
        .I3(value_r_reg[4]),
        .I4(value_r_reg[7]),
        .O(p_0_in__1[7]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \value_r[7]_i_2 
       (.I0(value_r_reg[3]),
        .I1(value_r_reg[2]),
        .I2(value_r_reg[1]),
        .I3(value_r_reg[0]),
        .O(\value_r[7]_i_2_n_0 ));
  FDCE \value_r_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(\value_r[0]_i_1_n_0 ),
        .Q(value_r_reg[0]));
  FDCE \value_r_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(p_0_in__1[1]),
        .Q(value_r_reg[1]));
  FDCE \value_r_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(p_0_in__1[2]),
        .Q(value_r_reg[2]));
  FDCE \value_r_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(p_0_in__1[3]),
        .Q(value_r_reg[3]));
  FDCE \value_r_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(p_0_in__1[4]),
        .Q(value_r_reg[4]));
  FDCE \value_r_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(p_0_in__1[5]),
        .Q(value_r_reg[5]));
  FDCE \value_r_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(p_0_in__1[6]),
        .Q(value_r_reg[6]));
  FDCE \value_r_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\fade_timer[17]_i_2_n_0 ),
        .D(p_0_in__1[7]),
        .Q(value_r_reg[7]));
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
