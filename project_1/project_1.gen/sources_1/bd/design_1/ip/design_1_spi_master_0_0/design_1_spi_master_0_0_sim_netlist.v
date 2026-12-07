// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
// Date        : Mon Dec  7 18:10:32 2026
// Host        : fedora running 64-bit Fedora Linux 44 (Workstation Edition)
// Command     : write_verilog -force -mode funcsim
//               /home/alexolaru131/project_1/project_1.gen/sources_1/bd/design_1/ip/design_1_spi_master_0_0/design_1_spi_master_0_0_sim_netlist.v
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
    rst,
    data,
    valid,
    last,
    ready,
    sclk,
    mosi,
    miso,
    cs,
    mi_data,
    mi_valid,
    mi_last,
    mi_ready);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_1_FCLK_CLK0, INSERT_VIP 0" *) input clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 rst RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rst, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input rst;
  input [7:0]data;
  input valid;
  input last;
  output ready;
  output sclk;
  output mosi;
  input miso;
  output cs;
  output [7:0]mi_data;
  output mi_valid;
  output mi_last;
  input mi_ready;

  wire clk;
  wire cs;
  wire [7:0]data;
  wire last;
  wire [7:0]mi_data;
  wire mi_last;
  wire mi_ready;
  wire mi_valid;
  wire miso;
  wire mosi;
  wire ready;
  wire rst;
  wire sclk;
  wire valid;

  design_1_spi_master_0_0_spi_master inst
       (.clk(clk),
        .cs(cs),
        .data(data),
        .last(last),
        .mi_data(mi_data),
        .mi_last(mi_last),
        .mi_ready(mi_ready),
        .mi_valid_reg_0(mi_valid),
        .miso(miso),
        .mosi(mosi),
        .ready(ready),
        .rst(rst),
        .sclk_reg_0(sclk),
        .valid(valid));
endmodule

(* ORIG_REF_NAME = "spi_master" *) 
module design_1_spi_master_0_0_spi_master
   (mosi,
    mi_data,
    sclk_reg_0,
    mi_valid_reg_0,
    ready,
    cs,
    mi_last,
    clk,
    miso,
    rst,
    mi_ready,
    valid,
    data,
    last);
  output mosi;
  output [7:0]mi_data;
  output sclk_reg_0;
  output mi_valid_reg_0;
  output ready;
  output cs;
  output mi_last;
  input clk;
  input miso;
  input rst;
  input mi_ready;
  input valid;
  input [7:0]data;
  input last;

  wire \bit_index[0]_i_1_n_0 ;
  wire \bit_index[1]_i_1_n_0 ;
  wire \bit_index[2]_i_1_n_0 ;
  wire \bit_index_reg_n_0_[0] ;
  wire \bit_index_reg_n_0_[1] ;
  wire \bit_index_reg_n_0_[2] ;
  wire busy;
  wire busy5_out;
  wire busy_i_1_n_0;
  wire byte_last;
  wire byte_last_i_1_n_0;
  wire clk;
  wire cs;
  wire cs_i_1_n_0;
  wire [7:0]data;
  wire [2:0]div_count;
  wire \div_count[0]_i_1_n_0 ;
  wire \div_count[1]_i_1_n_0 ;
  wire \div_count[2]_i_1_n_0 ;
  wire \div_count[2]_i_2_n_0 ;
  wire last;
  wire [7:0]mi_data;
  wire mi_last;
  wire mi_last_i_1_n_0;
  wire mi_ready;
  wire [7:0]mi_reg;
  wire [0:0]mi_reg_0;
  wire mi_valid3_out;
  wire mi_valid6_in;
  wire mi_valid_i_1_n_0;
  wire mi_valid_reg_0;
  wire miso;
  wire mosi;
  wire ready;
  wire rst;
  wire sclk_i_1_n_0;
  wire sclk_i_2_n_0;
  wire sclk_reg_0;
  wire shift_reg;
  wire \shift_reg[0]_i_1_n_0 ;
  wire \shift_reg[1]_i_1_n_0 ;
  wire \shift_reg[2]_i_1_n_0 ;
  wire \shift_reg[3]_i_1_n_0 ;
  wire \shift_reg[4]_i_1_n_0 ;
  wire \shift_reg[5]_i_1_n_0 ;
  wire \shift_reg[6]_i_1_n_0 ;
  wire \shift_reg[7]_i_2_n_0 ;
  wire \shift_reg[7]_i_3_n_0 ;
  wire \shift_reg_reg_n_0_[0] ;
  wire \shift_reg_reg_n_0_[1] ;
  wire \shift_reg_reg_n_0_[2] ;
  wire \shift_reg_reg_n_0_[3] ;
  wire \shift_reg_reg_n_0_[4] ;
  wire \shift_reg_reg_n_0_[5] ;
  wire \shift_reg_reg_n_0_[6] ;
  wire valid;

  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \bit_index[0]_i_1 
       (.I0(busy),
        .I1(\bit_index_reg_n_0_[0] ),
        .O(\bit_index[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'hD7)) 
    \bit_index[1]_i_1 
       (.I0(busy),
        .I1(\bit_index_reg_n_0_[0] ),
        .I2(\bit_index_reg_n_0_[1] ),
        .O(\bit_index[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'hDDD7)) 
    \bit_index[2]_i_1 
       (.I0(busy),
        .I1(\bit_index_reg_n_0_[2] ),
        .I2(\bit_index_reg_n_0_[1] ),
        .I3(\bit_index_reg_n_0_[0] ),
        .O(\bit_index[2]_i_1_n_0 ));
  FDCE \bit_index_reg[0] 
       (.C(clk),
        .CE(shift_reg),
        .CLR(sclk_i_2_n_0),
        .D(\bit_index[0]_i_1_n_0 ),
        .Q(\bit_index_reg_n_0_[0] ));
  FDCE \bit_index_reg[1] 
       (.C(clk),
        .CE(shift_reg),
        .CLR(sclk_i_2_n_0),
        .D(\bit_index[1]_i_1_n_0 ),
        .Q(\bit_index_reg_n_0_[1] ));
  FDCE \bit_index_reg[2] 
       (.C(clk),
        .CE(shift_reg),
        .CLR(sclk_i_2_n_0),
        .D(\bit_index[2]_i_1_n_0 ),
        .Q(\bit_index_reg_n_0_[2] ));
  LUT6 #(
    .INIT(64'hFFFFFEFFFFFF0000)) 
    busy_i_1
       (.I0(\bit_index_reg_n_0_[0] ),
        .I1(\bit_index_reg_n_0_[1] ),
        .I2(\bit_index_reg_n_0_[2] ),
        .I3(\shift_reg[7]_i_3_n_0 ),
        .I4(busy5_out),
        .I5(busy),
        .O(busy_i_1_n_0));
  FDCE busy_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(sclk_i_2_n_0),
        .D(busy_i_1_n_0),
        .Q(busy));
  LUT3 #(
    .INIT(8'hB8)) 
    byte_last_i_1
       (.I0(last),
        .I1(busy5_out),
        .I2(byte_last),
        .O(byte_last_i_1_n_0));
  FDCE byte_last_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(sclk_i_2_n_0),
        .D(byte_last_i_1_n_0),
        .Q(byte_last));
  LUT6 #(
    .INIT(64'hAA00BFFFAA008000)) 
    cs_i_1
       (.I0(busy),
        .I1(\shift_reg[7]_i_3_n_0 ),
        .I2(mi_valid6_in),
        .I3(byte_last),
        .I4(busy5_out),
        .I5(cs),
        .O(cs_i_1_n_0));
  LUT3 #(
    .INIT(8'h01)) 
    cs_i_2
       (.I0(\bit_index_reg_n_0_[0] ),
        .I1(\bit_index_reg_n_0_[1] ),
        .I2(\bit_index_reg_n_0_[2] ),
        .O(mi_valid6_in));
  FDPE cs_reg
       (.C(clk),
        .CE(1'b1),
        .D(cs_i_1_n_0),
        .PRE(sclk_i_2_n_0),
        .Q(cs));
  LUT3 #(
    .INIT(8'h38)) 
    \div_count[0]_i_1 
       (.I0(busy),
        .I1(\div_count[2]_i_2_n_0 ),
        .I2(div_count[0]),
        .O(\div_count[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h2F80)) 
    \div_count[1]_i_1 
       (.I0(busy),
        .I1(div_count[0]),
        .I2(\div_count[2]_i_2_n_0 ),
        .I3(div_count[1]),
        .O(\div_count[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h2AFF8000)) 
    \div_count[2]_i_1 
       (.I0(busy),
        .I1(div_count[1]),
        .I2(div_count[0]),
        .I3(\div_count[2]_i_2_n_0 ),
        .I4(div_count[2]),
        .O(\div_count[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hFFFFA200)) 
    \div_count[2]_i_2 
       (.I0(rst),
        .I1(mi_valid_reg_0),
        .I2(mi_ready),
        .I3(valid),
        .I4(busy),
        .O(\div_count[2]_i_2_n_0 ));
  FDCE \div_count_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(sclk_i_2_n_0),
        .D(\div_count[0]_i_1_n_0 ),
        .Q(div_count[0]));
  FDCE \div_count_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(sclk_i_2_n_0),
        .D(\div_count[1]_i_1_n_0 ),
        .Q(div_count[1]));
  FDCE \div_count_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(sclk_i_2_n_0),
        .D(\div_count[2]_i_1_n_0 ),
        .Q(div_count[2]));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \mi_data[7]_i_1 
       (.I0(sclk_reg_0),
        .I1(div_count[2]),
        .I2(busy),
        .I3(div_count[0]),
        .I4(div_count[1]),
        .I5(mi_valid6_in),
        .O(mi_valid3_out));
  FDCE \mi_data_reg[0] 
       (.C(clk),
        .CE(mi_valid3_out),
        .CLR(sclk_i_2_n_0),
        .D(mi_reg[0]),
        .Q(mi_data[0]));
  FDCE \mi_data_reg[1] 
       (.C(clk),
        .CE(mi_valid3_out),
        .CLR(sclk_i_2_n_0),
        .D(mi_reg[1]),
        .Q(mi_data[1]));
  FDCE \mi_data_reg[2] 
       (.C(clk),
        .CE(mi_valid3_out),
        .CLR(sclk_i_2_n_0),
        .D(mi_reg[2]),
        .Q(mi_data[2]));
  FDCE \mi_data_reg[3] 
       (.C(clk),
        .CE(mi_valid3_out),
        .CLR(sclk_i_2_n_0),
        .D(mi_reg[3]),
        .Q(mi_data[3]));
  FDCE \mi_data_reg[4] 
       (.C(clk),
        .CE(mi_valid3_out),
        .CLR(sclk_i_2_n_0),
        .D(mi_reg[4]),
        .Q(mi_data[4]));
  FDCE \mi_data_reg[5] 
       (.C(clk),
        .CE(mi_valid3_out),
        .CLR(sclk_i_2_n_0),
        .D(mi_reg[5]),
        .Q(mi_data[5]));
  FDCE \mi_data_reg[6] 
       (.C(clk),
        .CE(mi_valid3_out),
        .CLR(sclk_i_2_n_0),
        .D(mi_reg[6]),
        .Q(mi_data[6]));
  FDCE \mi_data_reg[7] 
       (.C(clk),
        .CE(mi_valid3_out),
        .CLR(sclk_i_2_n_0),
        .D(mi_reg[7]),
        .Q(mi_data[7]));
  LUT6 #(
    .INIT(64'hAA3F3F3FAA000000)) 
    mi_last_i_1
       (.I0(byte_last),
        .I1(mi_ready),
        .I2(mi_valid_reg_0),
        .I3(mi_valid6_in),
        .I4(\shift_reg[7]_i_3_n_0 ),
        .I5(mi_last),
        .O(mi_last_i_1_n_0));
  FDCE mi_last_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(sclk_i_2_n_0),
        .D(mi_last_i_1_n_0),
        .Q(mi_last));
  LUT5 #(
    .INIT(32'h00008000)) 
    \mi_reg[7]_i_1 
       (.I0(div_count[1]),
        .I1(div_count[0]),
        .I2(busy),
        .I3(div_count[2]),
        .I4(sclk_reg_0),
        .O(mi_reg_0));
  FDCE \mi_reg_reg[0] 
       (.C(clk),
        .CE(mi_reg_0),
        .CLR(sclk_i_2_n_0),
        .D(miso),
        .Q(mi_reg[0]));
  FDCE \mi_reg_reg[1] 
       (.C(clk),
        .CE(mi_reg_0),
        .CLR(sclk_i_2_n_0),
        .D(mi_reg[0]),
        .Q(mi_reg[1]));
  FDCE \mi_reg_reg[2] 
       (.C(clk),
        .CE(mi_reg_0),
        .CLR(sclk_i_2_n_0),
        .D(mi_reg[1]),
        .Q(mi_reg[2]));
  FDCE \mi_reg_reg[3] 
       (.C(clk),
        .CE(mi_reg_0),
        .CLR(sclk_i_2_n_0),
        .D(mi_reg[2]),
        .Q(mi_reg[3]));
  FDCE \mi_reg_reg[4] 
       (.C(clk),
        .CE(mi_reg_0),
        .CLR(sclk_i_2_n_0),
        .D(mi_reg[3]),
        .Q(mi_reg[4]));
  FDCE \mi_reg_reg[5] 
       (.C(clk),
        .CE(mi_reg_0),
        .CLR(sclk_i_2_n_0),
        .D(mi_reg[4]),
        .Q(mi_reg[5]));
  FDCE \mi_reg_reg[6] 
       (.C(clk),
        .CE(mi_reg_0),
        .CLR(sclk_i_2_n_0),
        .D(mi_reg[5]),
        .Q(mi_reg[6]));
  FDCE \mi_reg_reg[7] 
       (.C(clk),
        .CE(mi_reg_0),
        .CLR(sclk_i_2_n_0),
        .D(mi_reg[6]),
        .Q(mi_reg[7]));
  LUT6 #(
    .INIT(64'h4444444F44444444)) 
    mi_valid_i_1
       (.I0(mi_ready),
        .I1(mi_valid_reg_0),
        .I2(\bit_index_reg_n_0_[0] ),
        .I3(\bit_index_reg_n_0_[1] ),
        .I4(\bit_index_reg_n_0_[2] ),
        .I5(\shift_reg[7]_i_3_n_0 ),
        .O(mi_valid_i_1_n_0));
  FDCE mi_valid_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(sclk_i_2_n_0),
        .D(mi_valid_i_1_n_0),
        .Q(mi_valid_reg_0));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h4404)) 
    ready_INST_0
       (.I0(busy),
        .I1(rst),
        .I2(mi_valid_reg_0),
        .I3(mi_ready),
        .O(ready));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    sclk_i_1
       (.I0(div_count[2]),
        .I1(div_count[0]),
        .I2(div_count[1]),
        .I3(busy),
        .I4(sclk_reg_0),
        .O(sclk_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    sclk_i_2
       (.I0(rst),
        .O(sclk_i_2_n_0));
  FDCE sclk_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(sclk_i_2_n_0),
        .D(sclk_i_1_n_0),
        .Q(sclk_reg_0));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \shift_reg[0]_i_1 
       (.I0(data[0]),
        .I1(busy),
        .O(\shift_reg[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \shift_reg[1]_i_1 
       (.I0(\shift_reg_reg_n_0_[0] ),
        .I1(busy),
        .I2(data[1]),
        .O(\shift_reg[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \shift_reg[2]_i_1 
       (.I0(\shift_reg_reg_n_0_[1] ),
        .I1(busy),
        .I2(data[2]),
        .O(\shift_reg[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \shift_reg[3]_i_1 
       (.I0(\shift_reg_reg_n_0_[2] ),
        .I1(busy),
        .I2(data[3]),
        .O(\shift_reg[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \shift_reg[4]_i_1 
       (.I0(\shift_reg_reg_n_0_[3] ),
        .I1(busy),
        .I2(data[4]),
        .O(\shift_reg[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \shift_reg[5]_i_1 
       (.I0(\shift_reg_reg_n_0_[4] ),
        .I1(busy),
        .I2(data[5]),
        .O(\shift_reg[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \shift_reg[6]_i_1 
       (.I0(\shift_reg_reg_n_0_[5] ),
        .I1(busy),
        .I2(data[6]),
        .O(\shift_reg[6]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFE00)) 
    \shift_reg[7]_i_1 
       (.I0(\bit_index_reg_n_0_[0] ),
        .I1(\bit_index_reg_n_0_[1] ),
        .I2(\bit_index_reg_n_0_[2] ),
        .I3(\shift_reg[7]_i_3_n_0 ),
        .I4(busy5_out),
        .O(shift_reg));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \shift_reg[7]_i_2 
       (.I0(\shift_reg_reg_n_0_[6] ),
        .I1(busy),
        .I2(data[7]),
        .O(\shift_reg[7]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h80000000)) 
    \shift_reg[7]_i_3 
       (.I0(div_count[1]),
        .I1(div_count[0]),
        .I2(busy),
        .I3(div_count[2]),
        .I4(sclk_reg_0),
        .O(\shift_reg[7]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h0000A200)) 
    \shift_reg[7]_i_4 
       (.I0(rst),
        .I1(mi_valid_reg_0),
        .I2(mi_ready),
        .I3(valid),
        .I4(busy),
        .O(busy5_out));
  FDCE \shift_reg_reg[0] 
       (.C(clk),
        .CE(shift_reg),
        .CLR(sclk_i_2_n_0),
        .D(\shift_reg[0]_i_1_n_0 ),
        .Q(\shift_reg_reg_n_0_[0] ));
  FDCE \shift_reg_reg[1] 
       (.C(clk),
        .CE(shift_reg),
        .CLR(sclk_i_2_n_0),
        .D(\shift_reg[1]_i_1_n_0 ),
        .Q(\shift_reg_reg_n_0_[1] ));
  FDCE \shift_reg_reg[2] 
       (.C(clk),
        .CE(shift_reg),
        .CLR(sclk_i_2_n_0),
        .D(\shift_reg[2]_i_1_n_0 ),
        .Q(\shift_reg_reg_n_0_[2] ));
  FDCE \shift_reg_reg[3] 
       (.C(clk),
        .CE(shift_reg),
        .CLR(sclk_i_2_n_0),
        .D(\shift_reg[3]_i_1_n_0 ),
        .Q(\shift_reg_reg_n_0_[3] ));
  FDCE \shift_reg_reg[4] 
       (.C(clk),
        .CE(shift_reg),
        .CLR(sclk_i_2_n_0),
        .D(\shift_reg[4]_i_1_n_0 ),
        .Q(\shift_reg_reg_n_0_[4] ));
  FDCE \shift_reg_reg[5] 
       (.C(clk),
        .CE(shift_reg),
        .CLR(sclk_i_2_n_0),
        .D(\shift_reg[5]_i_1_n_0 ),
        .Q(\shift_reg_reg_n_0_[5] ));
  FDCE \shift_reg_reg[6] 
       (.C(clk),
        .CE(shift_reg),
        .CLR(sclk_i_2_n_0),
        .D(\shift_reg[6]_i_1_n_0 ),
        .Q(\shift_reg_reg_n_0_[6] ));
  FDCE \shift_reg_reg[7] 
       (.C(clk),
        .CE(shift_reg),
        .CLR(sclk_i_2_n_0),
        .D(\shift_reg[7]_i_2_n_0 ),
        .Q(mosi));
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
