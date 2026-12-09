// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
// Date        : Tue Dec  8 22:09:33 2026
// Host        : fedora running 64-bit Fedora Linux 44 (Workstation Edition)
// Command     : write_verilog -force -mode funcsim
//               /home/alexolaru131/Parallel-Processors/fpga/fpga.gen/sources_1/bd/design_1/ip/design_1_spi_master_0_0/design_1_spi_master_0_0_sim_netlist.v
// Design      : design_1_spi_master_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_spi_master_0_0,spi_master,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "spi_master,Vivado 2025.2" *) 
(* NotValidForBitStream *)
module design_1_spi_master_0_0
   (clk,
    reset_n,
    data,
    valid,
    last,
    ready,
    sclk,
    mosi,
    miso,
    cs_n,
    mi_data,
    mi_valid,
    mi_last,
    mi_ready);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0" *) input clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 reset_n RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME reset_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input reset_n;
  input [7:0]data;
  input valid;
  input last;
  output ready;
  output sclk;
  output mosi;
  input miso;
  output cs_n;
  output [7:0]mi_data;
  output mi_valid;
  output mi_last;
  input mi_ready;

  wire clk;
  wire cs_n;
  wire [7:0]data;
  wire last;
  wire [7:0]mi_data;
  wire mi_last;
  wire mi_ready;
  wire mi_valid;
  wire miso;
  wire mosi;
  wire ready;
  wire reset_n;
  wire sclk;
  wire valid;

  design_1_spi_master_0_0_spi_master inst
       (.Q(sclk),
        .clk(clk),
        .cs_n(cs_n),
        .data(data),
        .last(last),
        .mi_data(mi_data),
        .mi_last(mi_last),
        .mi_ready(mi_ready),
        .mi_valid_reg_0(mi_valid),
        .miso(miso),
        .mosi(mosi),
        .ready(ready),
        .reset_n(reset_n),
        .valid(valid));
endmodule

(* ORIG_REF_NAME = "spi_master" *) 
module design_1_spi_master_0_0_spi_master
   (Q,
    mosi,
    mi_data,
    mi_valid_reg_0,
    ready,
    cs_n,
    mi_last,
    clk,
    miso,
    reset_n,
    mi_ready,
    valid,
    data,
    last);
  output [0:0]Q;
  output mosi;
  output [7:0]mi_data;
  output mi_valid_reg_0;
  output ready;
  output cs_n;
  output mi_last;
  input clk;
  input miso;
  input reset_n;
  input mi_ready;
  input valid;
  input [7:0]data;
  input last;

  wire [0:0]Q;
  wire \bit_index[0]_i_1_n_0 ;
  wire \bit_index[1]_i_1_n_0 ;
  wire \bit_index[2]_i_1_n_0 ;
  wire \bit_index_reg_n_0_[0] ;
  wire \bit_index_reg_n_0_[1] ;
  wire \bit_index_reg_n_0_[2] ;
  wire byte_last;
  wire byte_last6_out;
  wire byte_last_i_1_n_0;
  wire clk;
  wire cs_n;
  wire cs_n_i_1_n_0;
  wire cs_n_i_2_n_0;
  wire [7:0]data;
  wire \div_count[0]_i_1_n_0 ;
  wire \div_count[1]_i_1_n_0 ;
  wire \div_count[2]_i_1_n_0 ;
  wire \div_count[2]_i_2_n_0 ;
  wire \div_count_reg_n_0_[0] ;
  wire \div_count_reg_n_0_[1] ;
  wire \div_count_reg_n_0_[2] ;
  wire last;
  wire [7:0]mi_data;
  wire mi_last;
  wire mi_last_i_1_n_0;
  wire mi_ready;
  wire [7:0]mi_reg;
  wire [0:0]mi_reg_0;
  wire mi_valid7_out;
  wire mi_valid_i_1_n_0;
  wire mi_valid_reg_0;
  wire miso;
  wire mosi;
  wire [2:0]next_state;
  wire [7:0]p_0_in;
  wire p_3_in20_in;
  wire ready;
  wire reset_n;
  wire shift_reg;
  wire \shift_reg[7]_i_3_n_0 ;
  wire \shift_reg[7]_i_4_n_0 ;
  wire \shift_reg_reg_n_0_[0] ;
  wire \shift_reg_reg_n_0_[1] ;
  wire \shift_reg_reg_n_0_[2] ;
  wire \shift_reg_reg_n_0_[3] ;
  wire \shift_reg_reg_n_0_[4] ;
  wire \shift_reg_reg_n_0_[5] ;
  wire \shift_reg_reg_n_0_[6] ;
  wire \state[0]_i_2_n_0 ;
  wire \state[2]_i_2_n_0 ;
  wire \state_reg_n_0_[0] ;
  wire valid;

  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \bit_index[0]_i_1 
       (.I0(\state_reg_n_0_[0] ),
        .I1(\bit_index_reg_n_0_[0] ),
        .O(\bit_index[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'hEB)) 
    \bit_index[1]_i_1 
       (.I0(\state_reg_n_0_[0] ),
        .I1(\bit_index_reg_n_0_[1] ),
        .I2(\bit_index_reg_n_0_[0] ),
        .O(\bit_index[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'hEEEB)) 
    \bit_index[2]_i_1 
       (.I0(\state_reg_n_0_[0] ),
        .I1(\bit_index_reg_n_0_[2] ),
        .I2(\bit_index_reg_n_0_[0] ),
        .I3(\bit_index_reg_n_0_[1] ),
        .O(\bit_index[2]_i_1_n_0 ));
  FDCE \bit_index_reg[0] 
       (.C(clk),
        .CE(shift_reg),
        .CLR(\state[2]_i_2_n_0 ),
        .D(\bit_index[0]_i_1_n_0 ),
        .Q(\bit_index_reg_n_0_[0] ));
  FDCE \bit_index_reg[1] 
       (.C(clk),
        .CE(shift_reg),
        .CLR(\state[2]_i_2_n_0 ),
        .D(\bit_index[1]_i_1_n_0 ),
        .Q(\bit_index_reg_n_0_[1] ));
  FDCE \bit_index_reg[2] 
       (.C(clk),
        .CE(shift_reg),
        .CLR(\state[2]_i_2_n_0 ),
        .D(\bit_index[2]_i_1_n_0 ),
        .Q(\bit_index_reg_n_0_[2] ));
  LUT3 #(
    .INIT(8'hB8)) 
    byte_last_i_1
       (.I0(last),
        .I1(byte_last6_out),
        .I2(byte_last),
        .O(byte_last_i_1_n_0));
  FDCE byte_last_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(\state[2]_i_2_n_0 ),
        .D(byte_last_i_1_n_0),
        .Q(byte_last));
  LUT6 #(
    .INIT(64'h4444FF7F44440040)) 
    cs_n_i_1
       (.I0(\state_reg_n_0_[0] ),
        .I1(byte_last),
        .I2(cs_n_i_2_n_0),
        .I3(\shift_reg[7]_i_3_n_0 ),
        .I4(byte_last6_out),
        .I5(cs_n),
        .O(cs_n_i_1_n_0));
  LUT5 #(
    .INIT(32'h00004000)) 
    cs_n_i_2
       (.I0(\state_reg_n_0_[0] ),
        .I1(\div_count_reg_n_0_[1] ),
        .I2(\div_count_reg_n_0_[0] ),
        .I3(\div_count_reg_n_0_[2] ),
        .I4(p_3_in20_in),
        .O(cs_n_i_2_n_0));
  FDPE cs_n_reg
       (.C(clk),
        .CE(1'b1),
        .D(cs_n_i_1_n_0),
        .PRE(\state[2]_i_2_n_0 ),
        .Q(cs_n));
  LUT3 #(
    .INIT(8'h34)) 
    \div_count[0]_i_1 
       (.I0(\state_reg_n_0_[0] ),
        .I1(\div_count[2]_i_2_n_0 ),
        .I2(\div_count_reg_n_0_[0] ),
        .O(\div_count[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h1F20)) 
    \div_count[1]_i_1 
       (.I0(\div_count_reg_n_0_[0] ),
        .I1(\state_reg_n_0_[0] ),
        .I2(\div_count[2]_i_2_n_0 ),
        .I3(\div_count_reg_n_0_[1] ),
        .O(\div_count[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h07FF0800)) 
    \div_count[2]_i_1 
       (.I0(\div_count_reg_n_0_[0] ),
        .I1(\div_count_reg_n_0_[1] ),
        .I2(\state_reg_n_0_[0] ),
        .I3(\div_count[2]_i_2_n_0 ),
        .I4(\div_count_reg_n_0_[2] ),
        .O(\div_count[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hD5DD5555)) 
    \div_count[2]_i_2 
       (.I0(\state_reg_n_0_[0] ),
        .I1(reset_n),
        .I2(mi_ready),
        .I3(mi_valid_reg_0),
        .I4(valid),
        .O(\div_count[2]_i_2_n_0 ));
  FDCE \div_count_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\state[2]_i_2_n_0 ),
        .D(\div_count[0]_i_1_n_0 ),
        .Q(\div_count_reg_n_0_[0] ));
  FDCE \div_count_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\state[2]_i_2_n_0 ),
        .D(\div_count[1]_i_1_n_0 ),
        .Q(\div_count_reg_n_0_[1] ));
  FDCE \div_count_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\state[2]_i_2_n_0 ),
        .D(\div_count[2]_i_1_n_0 ),
        .Q(\div_count_reg_n_0_[2] ));
  LUT6 #(
    .INIT(64'h0000000000004000)) 
    \mi_data[7]_i_1 
       (.I0(p_3_in20_in),
        .I1(\div_count_reg_n_0_[2] ),
        .I2(\div_count_reg_n_0_[0] ),
        .I3(\div_count_reg_n_0_[1] ),
        .I4(\state_reg_n_0_[0] ),
        .I5(\shift_reg[7]_i_3_n_0 ),
        .O(mi_valid7_out));
  FDCE \mi_data_reg[0] 
       (.C(clk),
        .CE(mi_valid7_out),
        .CLR(\state[2]_i_2_n_0 ),
        .D(mi_reg[0]),
        .Q(mi_data[0]));
  FDCE \mi_data_reg[1] 
       (.C(clk),
        .CE(mi_valid7_out),
        .CLR(\state[2]_i_2_n_0 ),
        .D(mi_reg[1]),
        .Q(mi_data[1]));
  FDCE \mi_data_reg[2] 
       (.C(clk),
        .CE(mi_valid7_out),
        .CLR(\state[2]_i_2_n_0 ),
        .D(mi_reg[2]),
        .Q(mi_data[2]));
  FDCE \mi_data_reg[3] 
       (.C(clk),
        .CE(mi_valid7_out),
        .CLR(\state[2]_i_2_n_0 ),
        .D(mi_reg[3]),
        .Q(mi_data[3]));
  FDCE \mi_data_reg[4] 
       (.C(clk),
        .CE(mi_valid7_out),
        .CLR(\state[2]_i_2_n_0 ),
        .D(mi_reg[4]),
        .Q(mi_data[4]));
  FDCE \mi_data_reg[5] 
       (.C(clk),
        .CE(mi_valid7_out),
        .CLR(\state[2]_i_2_n_0 ),
        .D(mi_reg[5]),
        .Q(mi_data[5]));
  FDCE \mi_data_reg[6] 
       (.C(clk),
        .CE(mi_valid7_out),
        .CLR(\state[2]_i_2_n_0 ),
        .D(mi_reg[6]),
        .Q(mi_data[6]));
  FDCE \mi_data_reg[7] 
       (.C(clk),
        .CE(mi_valid7_out),
        .CLR(\state[2]_i_2_n_0 ),
        .D(mi_reg[7]),
        .Q(mi_data[7]));
  LUT6 #(
    .INIT(64'h3FAA3F3F00AA0000)) 
    mi_last_i_1
       (.I0(byte_last),
        .I1(mi_ready),
        .I2(mi_valid_reg_0),
        .I3(\shift_reg[7]_i_3_n_0 ),
        .I4(cs_n_i_2_n_0),
        .I5(mi_last),
        .O(mi_last_i_1_n_0));
  FDCE mi_last_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(\state[2]_i_2_n_0 ),
        .D(mi_last_i_1_n_0),
        .Q(mi_last));
  LUT5 #(
    .INIT(32'h40000000)) 
    \mi_reg[7]_i_1 
       (.I0(\state_reg_n_0_[0] ),
        .I1(\div_count_reg_n_0_[1] ),
        .I2(\div_count_reg_n_0_[0] ),
        .I3(\div_count_reg_n_0_[2] ),
        .I4(p_3_in20_in),
        .O(mi_reg_0));
  FDCE \mi_reg_reg[0] 
       (.C(clk),
        .CE(mi_reg_0),
        .CLR(\state[2]_i_2_n_0 ),
        .D(miso),
        .Q(mi_reg[0]));
  FDCE \mi_reg_reg[1] 
       (.C(clk),
        .CE(mi_reg_0),
        .CLR(\state[2]_i_2_n_0 ),
        .D(mi_reg[0]),
        .Q(mi_reg[1]));
  FDCE \mi_reg_reg[2] 
       (.C(clk),
        .CE(mi_reg_0),
        .CLR(\state[2]_i_2_n_0 ),
        .D(mi_reg[1]),
        .Q(mi_reg[2]));
  FDCE \mi_reg_reg[3] 
       (.C(clk),
        .CE(mi_reg_0),
        .CLR(\state[2]_i_2_n_0 ),
        .D(mi_reg[2]),
        .Q(mi_reg[3]));
  FDCE \mi_reg_reg[4] 
       (.C(clk),
        .CE(mi_reg_0),
        .CLR(\state[2]_i_2_n_0 ),
        .D(mi_reg[3]),
        .Q(mi_reg[4]));
  FDCE \mi_reg_reg[5] 
       (.C(clk),
        .CE(mi_reg_0),
        .CLR(\state[2]_i_2_n_0 ),
        .D(mi_reg[4]),
        .Q(mi_reg[5]));
  FDCE \mi_reg_reg[6] 
       (.C(clk),
        .CE(mi_reg_0),
        .CLR(\state[2]_i_2_n_0 ),
        .D(mi_reg[5]),
        .Q(mi_reg[6]));
  FDCE \mi_reg_reg[7] 
       (.C(clk),
        .CE(mi_reg_0),
        .CLR(\state[2]_i_2_n_0 ),
        .D(mi_reg[6]),
        .Q(mi_reg[7]));
  LUT6 #(
    .INIT(64'h444444444444444F)) 
    mi_valid_i_1
       (.I0(mi_ready),
        .I1(mi_valid_reg_0),
        .I2(\shift_reg[7]_i_3_n_0 ),
        .I3(\state_reg_n_0_[0] ),
        .I4(\shift_reg[7]_i_4_n_0 ),
        .I5(p_3_in20_in),
        .O(mi_valid_i_1_n_0));
  FDCE mi_valid_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(\state[2]_i_2_n_0 ),
        .D(mi_valid_i_1_n_0),
        .Q(mi_valid_reg_0));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h8088)) 
    ready_INST_0
       (.I0(\state_reg_n_0_[0] ),
        .I1(reset_n),
        .I2(mi_ready),
        .I3(mi_valid_reg_0),
        .O(ready));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \shift_reg[0]_i_1 
       (.I0(\state_reg_n_0_[0] ),
        .I1(data[0]),
        .O(p_0_in[0]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \shift_reg[1]_i_1 
       (.I0(data[1]),
        .I1(\state_reg_n_0_[0] ),
        .I2(\shift_reg_reg_n_0_[0] ),
        .O(p_0_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \shift_reg[2]_i_1 
       (.I0(data[2]),
        .I1(\state_reg_n_0_[0] ),
        .I2(\shift_reg_reg_n_0_[1] ),
        .O(p_0_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \shift_reg[3]_i_1 
       (.I0(data[3]),
        .I1(\state_reg_n_0_[0] ),
        .I2(\shift_reg_reg_n_0_[2] ),
        .O(p_0_in[3]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \shift_reg[4]_i_1 
       (.I0(data[4]),
        .I1(\state_reg_n_0_[0] ),
        .I2(\shift_reg_reg_n_0_[3] ),
        .O(p_0_in[4]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \shift_reg[5]_i_1 
       (.I0(data[5]),
        .I1(\state_reg_n_0_[0] ),
        .I2(\shift_reg_reg_n_0_[4] ),
        .O(p_0_in[5]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \shift_reg[6]_i_1 
       (.I0(data[6]),
        .I1(\state_reg_n_0_[0] ),
        .I2(\shift_reg_reg_n_0_[5] ),
        .O(p_0_in[6]));
  LUT5 #(
    .INIT(32'hFFFF0002)) 
    \shift_reg[7]_i_1 
       (.I0(\shift_reg[7]_i_3_n_0 ),
        .I1(\state_reg_n_0_[0] ),
        .I2(\shift_reg[7]_i_4_n_0 ),
        .I3(p_3_in20_in),
        .I4(byte_last6_out),
        .O(shift_reg));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \shift_reg[7]_i_2 
       (.I0(data[7]),
        .I1(\state_reg_n_0_[0] ),
        .I2(\shift_reg_reg_n_0_[6] ),
        .O(p_0_in[7]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \shift_reg[7]_i_3 
       (.I0(\bit_index_reg_n_0_[1] ),
        .I1(\bit_index_reg_n_0_[0] ),
        .I2(\bit_index_reg_n_0_[2] ),
        .O(\shift_reg[7]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'h7F)) 
    \shift_reg[7]_i_4 
       (.I0(\div_count_reg_n_0_[1] ),
        .I1(\div_count_reg_n_0_[0] ),
        .I2(\div_count_reg_n_0_[2] ),
        .O(\shift_reg[7]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h88080000)) 
    \shift_reg[7]_i_5 
       (.I0(\state_reg_n_0_[0] ),
        .I1(valid),
        .I2(mi_valid_reg_0),
        .I3(mi_ready),
        .I4(reset_n),
        .O(byte_last6_out));
  FDCE \shift_reg_reg[0] 
       (.C(clk),
        .CE(shift_reg),
        .CLR(\state[2]_i_2_n_0 ),
        .D(p_0_in[0]),
        .Q(\shift_reg_reg_n_0_[0] ));
  FDCE \shift_reg_reg[1] 
       (.C(clk),
        .CE(shift_reg),
        .CLR(\state[2]_i_2_n_0 ),
        .D(p_0_in[1]),
        .Q(\shift_reg_reg_n_0_[1] ));
  FDCE \shift_reg_reg[2] 
       (.C(clk),
        .CE(shift_reg),
        .CLR(\state[2]_i_2_n_0 ),
        .D(p_0_in[2]),
        .Q(\shift_reg_reg_n_0_[2] ));
  FDCE \shift_reg_reg[3] 
       (.C(clk),
        .CE(shift_reg),
        .CLR(\state[2]_i_2_n_0 ),
        .D(p_0_in[3]),
        .Q(\shift_reg_reg_n_0_[3] ));
  FDCE \shift_reg_reg[4] 
       (.C(clk),
        .CE(shift_reg),
        .CLR(\state[2]_i_2_n_0 ),
        .D(p_0_in[4]),
        .Q(\shift_reg_reg_n_0_[4] ));
  FDCE \shift_reg_reg[5] 
       (.C(clk),
        .CE(shift_reg),
        .CLR(\state[2]_i_2_n_0 ),
        .D(p_0_in[5]),
        .Q(\shift_reg_reg_n_0_[5] ));
  FDCE \shift_reg_reg[6] 
       (.C(clk),
        .CE(shift_reg),
        .CLR(\state[2]_i_2_n_0 ),
        .D(p_0_in[6]),
        .Q(\shift_reg_reg_n_0_[6] ));
  FDCE \shift_reg_reg[7] 
       (.C(clk),
        .CE(shift_reg),
        .CLR(\state[2]_i_2_n_0 ),
        .D(p_0_in[7]),
        .Q(mosi));
  LUT6 #(
    .INIT(64'hFFFFFFFF00000004)) 
    \state[0]_i_1 
       (.I0(\shift_reg[7]_i_4_n_0 ),
        .I1(Q),
        .I2(\bit_index_reg_n_0_[2] ),
        .I3(\bit_index_reg_n_0_[0] ),
        .I4(\bit_index_reg_n_0_[1] ),
        .I5(\state[0]_i_2_n_0 ),
        .O(next_state[0]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h5DFF0000)) 
    \state[0]_i_2 
       (.I0(valid),
        .I1(mi_valid_reg_0),
        .I2(mi_ready),
        .I3(reset_n),
        .I4(\state_reg_n_0_[0] ),
        .O(\state[0]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFFAAEAEA)) 
    \state[1]_i_1 
       (.I0(byte_last6_out),
        .I1(Q),
        .I2(\shift_reg[7]_i_3_n_0 ),
        .I3(p_3_in20_in),
        .I4(\shift_reg[7]_i_4_n_0 ),
        .O(next_state[1]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'hEAAA2AAA)) 
    \state[2]_i_1 
       (.I0(Q),
        .I1(\div_count_reg_n_0_[1] ),
        .I2(\div_count_reg_n_0_[0] ),
        .I3(\div_count_reg_n_0_[2] ),
        .I4(p_3_in20_in),
        .O(next_state[2]));
  LUT1 #(
    .INIT(2'h1)) 
    \state[2]_i_2 
       (.I0(reset_n),
        .O(\state[2]_i_2_n_0 ));
  FDPE \state_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(next_state[0]),
        .PRE(\state[2]_i_2_n_0 ),
        .Q(\state_reg_n_0_[0] ));
  FDCE \state_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\state[2]_i_2_n_0 ),
        .D(next_state[1]),
        .Q(p_3_in20_in));
  FDCE \state_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\state[2]_i_2_n_0 ),
        .D(next_state[2]),
        .Q(Q));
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
