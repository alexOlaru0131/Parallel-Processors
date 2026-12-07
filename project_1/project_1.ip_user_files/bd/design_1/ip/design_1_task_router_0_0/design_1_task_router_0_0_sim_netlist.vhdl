-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
-- Date        : Sun Dec  6 21:34:13 2026
-- Host        : fedora running 64-bit Fedora Linux 44 (Workstation Edition)
-- Command     : write_vhdl -force -mode funcsim
--               /home/alexolaru131/project_1/project_1.gen/sources_1/bd/design_1/ip/design_1_task_router_0_0/design_1_task_router_0_0_sim_netlist.vhdl
-- Design      : design_1_task_router_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_task_router_0_0_task_router is
  port (
    task_led : out STD_LOGIC_VECTOR ( 2 downto 0 );
    task_done : out STD_LOGIC;
    task_ready : out STD_LOGIC;
    worker_valid : out STD_LOGIC_VECTOR ( 2 downto 0 );
    task_last : in STD_LOGIC;
    worker_ready : in STD_LOGIC_VECTOR ( 2 downto 0 );
    clk : in STD_LOGIC;
    rst : in STD_LOGIC;
    task_valid : in STD_LOGIC;
    worker_select : in STD_LOGIC_VECTOR ( 2 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_task_router_0_0_task_router : entity is "task_router";
end design_1_task_router_0_0_task_router;

architecture STRUCTURE of design_1_task_router_0_0_task_router is
  signal current_worker : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal current_worker1 : STD_LOGIC;
  signal \current_worker[0]_i_1_n_0\ : STD_LOGIC;
  signal \current_worker[1]_i_1_n_0\ : STD_LOGIC;
  signal \current_worker[2]_i_1_n_0\ : STD_LOGIC;
  signal \current_worker[2]_i_2_n_0\ : STD_LOGIC;
  signal \current_worker[2]_i_3_n_0\ : STD_LOGIC;
  signal \^task_led\ : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal \task_ready0__2\ : STD_LOGIC_VECTOR ( 2 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \current_worker[2]_i_4\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \current_worker[2]_i_5\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of task_done_INST_0_i_1 : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of task_done_INST_0_i_2 : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \task_led[0]_INST_0\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \task_led[1]_INST_0\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \task_led[2]_INST_0\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \worker_valid[0]_INST_0\ : label is "soft_lutpair1";
begin
  task_led(2 downto 0) <= \^task_led\(2 downto 0);
\current_worker[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"55005700"
    )
        port map (
      I0 => task_last,
      I1 => \task_ready0__2\(1),
      I2 => \task_ready0__2\(2),
      I3 => \^task_led\(0),
      I4 => worker_ready(0),
      O => \current_worker[0]_i_1_n_0\
    );
\current_worker[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"50505070"
    )
        port map (
      I0 => task_last,
      I1 => worker_ready(1),
      I2 => \^task_led\(1),
      I3 => \task_ready0__2\(2),
      I4 => \task_ready0__2\(0),
      O => \current_worker[1]_i_1_n_0\
    );
\current_worker[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E0E0E0E0E0E0E000"
    )
        port map (
      I0 => task_last,
      I1 => current_worker1,
      I2 => task_valid,
      I3 => \task_ready0__2\(1),
      I4 => \task_ready0__2\(2),
      I5 => \task_ready0__2\(0),
      O => \current_worker[2]_i_1_n_0\
    );
\current_worker[2]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"55005700"
    )
        port map (
      I0 => task_last,
      I1 => \task_ready0__2\(1),
      I2 => worker_ready(2),
      I3 => \^task_led\(2),
      I4 => \task_ready0__2\(0),
      O => \current_worker[2]_i_2_n_0\
    );
\current_worker[2]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => rst,
      O => \current_worker[2]_i_3_n_0\
    );
\current_worker[2]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => current_worker(1),
      I1 => current_worker(0),
      I2 => current_worker(2),
      O => current_worker1
    );
\current_worker[2]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"CCCE0000"
    )
        port map (
      I0 => worker_select(0),
      I1 => current_worker(0),
      I2 => current_worker(1),
      I3 => current_worker(2),
      I4 => worker_ready(0),
      O => \task_ready0__2\(0)
    );
\current_worker_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \current_worker[2]_i_1_n_0\,
      CLR => \current_worker[2]_i_3_n_0\,
      D => \current_worker[0]_i_1_n_0\,
      Q => current_worker(0)
    );
\current_worker_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \current_worker[2]_i_1_n_0\,
      CLR => \current_worker[2]_i_3_n_0\,
      D => \current_worker[1]_i_1_n_0\,
      Q => current_worker(1)
    );
\current_worker_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \current_worker[2]_i_1_n_0\,
      CLR => \current_worker[2]_i_3_n_0\,
      D => \current_worker[2]_i_2_n_0\,
      Q => current_worker(2)
    );
task_done_INST_0: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFF8000000000000"
    )
        port map (
      I0 => worker_ready(0),
      I1 => \^task_led\(0),
      I2 => \task_ready0__2\(2),
      I3 => \task_ready0__2\(1),
      I4 => task_valid,
      I5 => task_last,
      O => task_done
    );
task_done_INST_0_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"CDCC0000"
    )
        port map (
      I0 => current_worker(1),
      I1 => current_worker(2),
      I2 => current_worker(0),
      I3 => worker_select(2),
      I4 => worker_ready(2),
      O => \task_ready0__2\(2)
    );
task_done_INST_0_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AABA0000"
    )
        port map (
      I0 => current_worker(1),
      I1 => current_worker(0),
      I2 => worker_select(1),
      I3 => current_worker(2),
      I4 => worker_ready(1),
      O => \task_ready0__2\(1)
    );
\task_led[0]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F1F0"
    )
        port map (
      I0 => current_worker(2),
      I1 => current_worker(1),
      I2 => current_worker(0),
      I3 => worker_select(0),
      O => \^task_led\(0)
    );
\task_led[1]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FF04"
    )
        port map (
      I0 => current_worker(2),
      I1 => worker_select(1),
      I2 => current_worker(0),
      I3 => current_worker(1),
      O => \^task_led\(1)
    );
\task_led[2]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F0F2"
    )
        port map (
      I0 => worker_select(2),
      I1 => current_worker(0),
      I2 => current_worker(2),
      I3 => current_worker(1),
      O => \^task_led\(2)
    );
task_ready_INST_0: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => worker_ready(0),
      I1 => \^task_led\(0),
      I2 => \^task_led\(2),
      I3 => worker_ready(2),
      I4 => \^task_led\(1),
      I5 => worker_ready(1),
      O => task_ready
    );
\worker_valid[0]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"CCCE0000"
    )
        port map (
      I0 => worker_select(0),
      I1 => current_worker(0),
      I2 => current_worker(1),
      I3 => current_worker(2),
      I4 => task_valid,
      O => worker_valid(0)
    );
\worker_valid[1]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AABA0000"
    )
        port map (
      I0 => current_worker(1),
      I1 => current_worker(0),
      I2 => worker_select(1),
      I3 => current_worker(2),
      I4 => task_valid,
      O => worker_valid(1)
    );
\worker_valid[2]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"CDCC0000"
    )
        port map (
      I0 => current_worker(1),
      I1 => current_worker(2),
      I2 => current_worker(0),
      I3 => worker_select(2),
      I4 => task_valid,
      O => worker_valid(2)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_task_router_0_0 is
  port (
    clk : in STD_LOGIC;
    rst : in STD_LOGIC;
    task_valid : in STD_LOGIC;
    task_last : in STD_LOGIC;
    task_data : in STD_LOGIC_VECTOR ( 7 downto 0 );
    task_ready : out STD_LOGIC;
    worker_select : in STD_LOGIC_VECTOR ( 2 downto 0 );
    worker_ready : in STD_LOGIC_VECTOR ( 2 downto 0 );
    worker_valid : out STD_LOGIC_VECTOR ( 2 downto 0 );
    data : out STD_LOGIC_VECTOR ( 7 downto 0 );
    task_done : out STD_LOGIC;
    task_led : out STD_LOGIC_VECTOR ( 2 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_task_router_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_task_router_0_0 : entity is "design_1_task_router_0_0,task_router,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of design_1_task_router_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of design_1_task_router_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of design_1_task_router_0_0 : entity is "task_router,Vivado 2025.2";
end design_1_task_router_0_0;

architecture STRUCTURE of design_1_task_router_0_0 is
  signal \^task_data\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of clk : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_1_FCLK_CLK0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of rst : signal is "xilinx.com:signal:reset:1.0 rst RST";
  attribute X_INTERFACE_MODE of rst : signal is "slave";
  attribute X_INTERFACE_PARAMETER of rst : signal is "XIL_INTERFACENAME rst, POLARITY ACTIVE_LOW, INSERT_VIP 0";
begin
  \^task_data\(7 downto 0) <= task_data(7 downto 0);
  data(7 downto 0) <= \^task_data\(7 downto 0);
inst: entity work.design_1_task_router_0_0_task_router
     port map (
      clk => clk,
      rst => rst,
      task_done => task_done,
      task_last => task_last,
      task_led(2 downto 0) => task_led(2 downto 0),
      task_ready => task_ready,
      task_valid => task_valid,
      worker_ready(2 downto 0) => worker_ready(2 downto 0),
      worker_select(2 downto 0) => worker_select(2 downto 0),
      worker_valid(2 downto 0) => worker_valid(2 downto 0)
    );
end STRUCTURE;
