-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
-- Date        : Tue Dec  8 23:12:01 2026
-- Host        : fedora running 64-bit Fedora Linux 44 (Workstation Edition)
-- Command     : write_vhdl -force -mode synth_stub
--               /home/alexolaru131/Parallel-Processors/fpga/fpga.gen/sources_1/bd/design_1/ip/design_1_task_router_0_0/design_1_task_router_0_0_stub.vhdl
-- Design      : design_1_task_router_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity design_1_task_router_0_0 is
  Port ( 
    clk : in STD_LOGIC;
    reset_n : in STD_LOGIC;
    task_valid : in STD_LOGIC;
    task_last : in STD_LOGIC;
    task_data : in STD_LOGIC_VECTOR ( 7 downto 0 );
    task_ready : out STD_LOGIC;
    task_done : out STD_LOGIC;
    worker_select : in STD_LOGIC_VECTOR ( 2 downto 0 );
    worker_ready : in STD_LOGIC_VECTOR ( 2 downto 0 );
    worker_valid : out STD_LOGIC_VECTOR ( 2 downto 0 );
    data : out STD_LOGIC_VECTOR ( 7 downto 0 );
    last_worker_accepted : out STD_LOGIC_VECTOR ( 2 downto 0 )
  );

  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_task_router_0_0 : entity is "design_1_task_router_0_0,task_router,{}";
  attribute CORE_GENERATION_INFO : string;
  attribute CORE_GENERATION_INFO of design_1_task_router_0_0 : entity is "design_1_task_router_0_0,task_router,{x_ipProduct=Vivado 2025.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=task_router,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of design_1_task_router_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of design_1_task_router_0_0 : entity is "module_ref";
end design_1_task_router_0_0;

architecture stub of design_1_task_router_0_0 is
  attribute syn_black_box : boolean;
  attribute black_box_pad_pin : string;
  attribute syn_black_box of stub : architecture is true;
  attribute black_box_pad_pin of stub : architecture is "clk,reset_n,task_valid,task_last,task_data[7:0],task_ready,task_done,worker_select[2:0],worker_ready[2:0],worker_valid[2:0],data[7:0],last_worker_accepted[2:0]";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of clk : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of reset_n : signal is "xilinx.com:signal:reset:1.0 reset_n RST";
  attribute X_INTERFACE_MODE of reset_n : signal is "slave";
  attribute X_INTERFACE_PARAMETER of reset_n : signal is "XIL_INTERFACENAME reset_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of stub : architecture is "task_router,Vivado 2025.2";
begin
end;
