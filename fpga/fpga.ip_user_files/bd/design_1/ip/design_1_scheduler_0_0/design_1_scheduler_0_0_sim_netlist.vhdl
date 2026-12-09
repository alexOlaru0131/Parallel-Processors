-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
-- Date        : Tue Dec  8 20:29:54 2026
-- Host        : fedora running 64-bit Fedora Linux 44 (Workstation Edition)
-- Command     : write_vhdl -force -mode funcsim
--               /home/alexolaru131/Parallel-Processors/fpga/fpga.gen/sources_1/bd/design_1/ip/design_1_scheduler_0_0/design_1_scheduler_0_0_sim_netlist.vhdl
-- Design      : design_1_scheduler_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_scheduler_0_0_scheduler is
  port (
    worker_select : out STD_LOGIC_VECTOR ( 2 downto 0 );
    worker_ready : in STD_LOGIC_VECTOR ( 2 downto 0 );
    clk : in STD_LOGIC;
    reset_n : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_scheduler_0_0_scheduler : entity is "scheduler";
end design_1_scheduler_0_0_scheduler;

architecture STRUCTURE of design_1_scheduler_0_0_scheduler is
  signal \next_state0__0\ : STD_LOGIC;
  signal state : STD_LOGIC_VECTOR ( 1 to 1 );
  signal \state[1]_i_1_n_0\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of next_state0 : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \worker_select[0]_INST_0\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \worker_select[1]_INST_0\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \worker_select[2]_INST_0\ : label is "soft_lutpair0";
begin
next_state0: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => worker_ready(0),
      I1 => worker_ready(2),
      I2 => worker_ready(1),
      O => \next_state0__0\
    );
\state[1]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => reset_n,
      O => \state[1]_i_1_n_0\
    );
\state_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \state[1]_i_1_n_0\,
      D => \next_state0__0\,
      Q => state(1)
    );
\worker_select[0]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state(1),
      I1 => worker_ready(0),
      O => worker_select(0)
    );
\worker_select[1]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => state(1),
      I1 => worker_ready(0),
      I2 => worker_ready(1),
      O => worker_select(1)
    );
\worker_select[2]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0200"
    )
        port map (
      I0 => state(1),
      I1 => worker_ready(1),
      I2 => worker_ready(0),
      I3 => worker_ready(2),
      O => worker_select(2)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_scheduler_0_0 is
  port (
    clk : in STD_LOGIC;
    reset_n : in STD_LOGIC;
    worker_ready : in STD_LOGIC_VECTOR ( 2 downto 0 );
    worker_select : out STD_LOGIC_VECTOR ( 2 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_scheduler_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_scheduler_0_0 : entity is "design_1_scheduler_0_0,scheduler,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of design_1_scheduler_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of design_1_scheduler_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of design_1_scheduler_0_0 : entity is "scheduler,Vivado 2025.2";
end design_1_scheduler_0_0;

architecture STRUCTURE of design_1_scheduler_0_0 is
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of clk : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of reset_n : signal is "xilinx.com:signal:reset:1.0 reset_n RST";
  attribute X_INTERFACE_MODE of reset_n : signal is "slave";
  attribute X_INTERFACE_PARAMETER of reset_n : signal is "XIL_INTERFACENAME reset_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
begin
inst: entity work.design_1_scheduler_0_0_scheduler
     port map (
      clk => clk,
      reset_n => reset_n,
      worker_ready(2 downto 0) => worker_ready(2 downto 0),
      worker_select(2 downto 0) => worker_select(2 downto 0)
    );
end STRUCTURE;
