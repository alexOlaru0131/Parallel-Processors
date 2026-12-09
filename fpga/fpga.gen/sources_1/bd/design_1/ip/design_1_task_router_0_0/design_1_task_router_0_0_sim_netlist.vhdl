-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
-- Date        : Tue Dec  8 23:12:01 2026
-- Host        : fedora running 64-bit Fedora Linux 44 (Workstation Edition)
-- Command     : write_vhdl -force -mode funcsim
--               /home/alexolaru131/Parallel-Processors/fpga/fpga.gen/sources_1/bd/design_1/ip/design_1_task_router_0_0/design_1_task_router_0_0_sim_netlist.vhdl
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
    last_worker_accepted : out STD_LOGIC_VECTOR ( 2 downto 0 );
    task_done : out STD_LOGIC;
    worker_valid : out STD_LOGIC_VECTOR ( 2 downto 0 );
    task_ready : out STD_LOGIC;
    clk : in STD_LOGIC;
    worker_select : in STD_LOGIC_VECTOR ( 2 downto 0 );
    task_last : in STD_LOGIC;
    task_valid : in STD_LOGIC;
    worker_ready : in STD_LOGIC_VECTOR ( 2 downto 0 );
    reset_n : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_task_router_0_0_task_router : entity is "task_router";
end design_1_task_router_0_0_task_router;

architecture STRUCTURE of design_1_task_router_0_0_task_router is
  signal active_workers : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal \current_workers[0]_i_1_n_0\ : STD_LOGIC;
  signal \current_workers[1]_i_1_n_0\ : STD_LOGIC;
  signal \current_workers[2]_i_1_n_0\ : STD_LOGIC;
  signal \current_workers_reg_n_0_[0]\ : STD_LOGIC;
  signal \current_workers_reg_n_0_[1]\ : STD_LOGIC;
  signal \current_workers_reg_n_0_[2]\ : STD_LOGIC;
  signal next_state : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal p_0_in1_in : STD_LOGIC;
  signal p_8_in : STD_LOGIC;
  signal \state[1]_i_2_n_0\ : STD_LOGIC;
  signal \state_reg_n_0_[0]\ : STD_LOGIC;
  signal \task_ready0__2\ : STD_LOGIC_VECTOR ( 2 to 2 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \current_workers[0]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \current_workers[1]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \current_workers[2]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \last_worker_accepted[0]_INST_0\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \last_worker_accepted[1]_INST_0\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \last_worker_accepted[2]_INST_0\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \state[0]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of task_done_INST_0 : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of task_done_INST_0_i_2 : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of task_ready_INST_0_i_1 : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of task_ready_INST_0_i_3 : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \worker_valid[0]_INST_0\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \worker_valid[1]_INST_0\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \worker_valid[2]_INST_0\ : label is "soft_lutpair4";
begin
\current_workers[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"23FF2000"
    )
        port map (
      I0 => worker_select(0),
      I1 => task_last,
      I2 => \state_reg_n_0_[0]\,
      I3 => p_8_in,
      I4 => \current_workers_reg_n_0_[0]\,
      O => \current_workers[0]_i_1_n_0\
    );
\current_workers[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"23FF2000"
    )
        port map (
      I0 => worker_select(1),
      I1 => task_last,
      I2 => \state_reg_n_0_[0]\,
      I3 => p_8_in,
      I4 => \current_workers_reg_n_0_[1]\,
      O => \current_workers[1]_i_1_n_0\
    );
\current_workers[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"23FF2000"
    )
        port map (
      I0 => worker_select(2),
      I1 => task_last,
      I2 => \state_reg_n_0_[0]\,
      I3 => p_8_in,
      I4 => \current_workers_reg_n_0_[2]\,
      O => \current_workers[2]_i_1_n_0\
    );
\current_workers_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \state[1]_i_2_n_0\,
      D => \current_workers[0]_i_1_n_0\,
      Q => \current_workers_reg_n_0_[0]\
    );
\current_workers_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \state[1]_i_2_n_0\,
      D => \current_workers[1]_i_1_n_0\,
      Q => \current_workers_reg_n_0_[1]\
    );
\current_workers_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \state[1]_i_2_n_0\,
      D => \current_workers[2]_i_1_n_0\,
      Q => \current_workers_reg_n_0_[2]\
    );
\last_worker_accepted[0]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"88800080"
    )
        port map (
      I0 => p_8_in,
      I1 => task_last,
      I2 => \current_workers_reg_n_0_[0]\,
      I3 => \state_reg_n_0_[0]\,
      I4 => worker_select(0),
      O => last_worker_accepted(0)
    );
\last_worker_accepted[1]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"88800080"
    )
        port map (
      I0 => p_8_in,
      I1 => task_last,
      I2 => \current_workers_reg_n_0_[1]\,
      I3 => \state_reg_n_0_[0]\,
      I4 => worker_select(1),
      O => last_worker_accepted(1)
    );
\last_worker_accepted[2]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"88800080"
    )
        port map (
      I0 => p_8_in,
      I1 => task_last,
      I2 => \current_workers_reg_n_0_[2]\,
      I3 => \state_reg_n_0_[0]\,
      I4 => worker_select(2),
      O => last_worker_accepted(2)
    );
\state[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"E0AA"
    )
        port map (
      I0 => \state_reg_n_0_[0]\,
      I1 => p_0_in1_in,
      I2 => task_last,
      I3 => p_8_in,
      O => next_state(0)
    );
\state[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3F20"
    )
        port map (
      I0 => \state_reg_n_0_[0]\,
      I1 => task_last,
      I2 => p_8_in,
      I3 => p_0_in1_in,
      O => next_state(1)
    );
\state[1]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => reset_n,
      O => \state[1]_i_2_n_0\
    );
\state_reg[0]\: unisim.vcomponents.FDPE
     port map (
      C => clk,
      CE => '1',
      D => next_state(0),
      PRE => \state[1]_i_2_n_0\,
      Q => \state_reg_n_0_[0]\
    );
\state_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \state[1]_i_2_n_0\,
      D => next_state(1),
      Q => p_0_in1_in
    );
task_done_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => task_last,
      I1 => p_8_in,
      O => task_done
    );
task_done_INST_0_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAA80AA80AA80"
    )
        port map (
      I0 => task_valid,
      I1 => worker_ready(1),
      I2 => active_workers(1),
      I3 => \task_ready0__2\(2),
      I4 => active_workers(0),
      I5 => worker_ready(0),
      O => p_8_in
    );
task_done_INST_0_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"E200"
    )
        port map (
      I0 => \current_workers_reg_n_0_[2]\,
      I1 => \state_reg_n_0_[0]\,
      I2 => worker_select(2),
      I3 => worker_ready(2),
      O => \task_ready0__2\(2)
    );
task_ready_INST_0: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => worker_ready(0),
      I1 => active_workers(0),
      I2 => active_workers(2),
      I3 => worker_ready(2),
      I4 => active_workers(1),
      I5 => worker_ready(1),
      O => task_ready
    );
task_ready_INST_0_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => worker_select(0),
      I1 => \state_reg_n_0_[0]\,
      I2 => \current_workers_reg_n_0_[0]\,
      O => active_workers(0)
    );
task_ready_INST_0_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => worker_select(2),
      I1 => \state_reg_n_0_[0]\,
      I2 => \current_workers_reg_n_0_[2]\,
      O => active_workers(2)
    );
task_ready_INST_0_i_3: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => worker_select(1),
      I1 => \state_reg_n_0_[0]\,
      I2 => \current_workers_reg_n_0_[1]\,
      O => active_workers(1)
    );
\worker_valid[0]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"E200"
    )
        port map (
      I0 => \current_workers_reg_n_0_[0]\,
      I1 => \state_reg_n_0_[0]\,
      I2 => worker_select(0),
      I3 => task_valid,
      O => worker_valid(0)
    );
\worker_valid[1]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"E200"
    )
        port map (
      I0 => \current_workers_reg_n_0_[1]\,
      I1 => \state_reg_n_0_[0]\,
      I2 => worker_select(1),
      I3 => task_valid,
      O => worker_valid(1)
    );
\worker_valid[2]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"E200"
    )
        port map (
      I0 => \current_workers_reg_n_0_[2]\,
      I1 => \state_reg_n_0_[0]\,
      I2 => worker_select(2),
      I3 => task_valid,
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
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of reset_n : signal is "xilinx.com:signal:reset:1.0 reset_n RST";
  attribute X_INTERFACE_MODE of reset_n : signal is "slave";
  attribute X_INTERFACE_PARAMETER of reset_n : signal is "XIL_INTERFACENAME reset_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
begin
  \^task_data\(7 downto 0) <= task_data(7 downto 0);
  data(7 downto 0) <= \^task_data\(7 downto 0);
inst: entity work.design_1_task_router_0_0_task_router
     port map (
      clk => clk,
      last_worker_accepted(2 downto 0) => last_worker_accepted(2 downto 0),
      reset_n => reset_n,
      task_done => task_done,
      task_last => task_last,
      task_ready => task_ready,
      task_valid => task_valid,
      worker_ready(2 downto 0) => worker_ready(2 downto 0),
      worker_select(2 downto 0) => worker_select(2 downto 0),
      worker_valid(2 downto 0) => worker_valid(2 downto 0)
    );
end STRUCTURE;
