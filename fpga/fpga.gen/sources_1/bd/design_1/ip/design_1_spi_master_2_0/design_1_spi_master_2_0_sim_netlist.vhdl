-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
-- Date        : Tue Dec  8 22:09:33 2026
-- Host        : fedora running 64-bit Fedora Linux 44 (Workstation Edition)
-- Command     : write_vhdl -force -mode funcsim
--               /home/alexolaru131/Parallel-Processors/fpga/fpga.gen/sources_1/bd/design_1/ip/design_1_spi_master_2_0/design_1_spi_master_2_0_sim_netlist.vhdl
-- Design      : design_1_spi_master_2_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_spi_master_2_0_spi_master is
  port (
    Q : out STD_LOGIC_VECTOR ( 0 to 0 );
    mosi : out STD_LOGIC;
    mi_data : out STD_LOGIC_VECTOR ( 7 downto 0 );
    mi_valid_reg_0 : out STD_LOGIC;
    ready : out STD_LOGIC;
    cs_n : out STD_LOGIC;
    mi_last : out STD_LOGIC;
    clk : in STD_LOGIC;
    miso : in STD_LOGIC;
    reset_n : in STD_LOGIC;
    mi_ready : in STD_LOGIC;
    valid : in STD_LOGIC;
    data : in STD_LOGIC_VECTOR ( 7 downto 0 );
    last : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_spi_master_2_0_spi_master : entity is "spi_master";
end design_1_spi_master_2_0_spi_master;

architecture STRUCTURE of design_1_spi_master_2_0_spi_master is
  signal \^q\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \bit_index[0]_i_1_n_0\ : STD_LOGIC;
  signal \bit_index[1]_i_1_n_0\ : STD_LOGIC;
  signal \bit_index[2]_i_1_n_0\ : STD_LOGIC;
  signal \bit_index_reg_n_0_[0]\ : STD_LOGIC;
  signal \bit_index_reg_n_0_[1]\ : STD_LOGIC;
  signal \bit_index_reg_n_0_[2]\ : STD_LOGIC;
  signal byte_last : STD_LOGIC;
  signal byte_last6_out : STD_LOGIC;
  signal byte_last_i_1_n_0 : STD_LOGIC;
  signal \^cs_n\ : STD_LOGIC;
  signal cs_n_i_1_n_0 : STD_LOGIC;
  signal cs_n_i_2_n_0 : STD_LOGIC;
  signal \div_count[0]_i_1_n_0\ : STD_LOGIC;
  signal \div_count[1]_i_1_n_0\ : STD_LOGIC;
  signal \div_count[2]_i_1_n_0\ : STD_LOGIC;
  signal \div_count[2]_i_2_n_0\ : STD_LOGIC;
  signal \div_count_reg_n_0_[0]\ : STD_LOGIC;
  signal \div_count_reg_n_0_[1]\ : STD_LOGIC;
  signal \div_count_reg_n_0_[2]\ : STD_LOGIC;
  signal \^mi_last\ : STD_LOGIC;
  signal mi_last_i_1_n_0 : STD_LOGIC;
  signal mi_reg : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal mi_reg_0 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal mi_valid7_out : STD_LOGIC;
  signal mi_valid_i_1_n_0 : STD_LOGIC;
  signal \^mi_valid_reg_0\ : STD_LOGIC;
  signal next_state : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal p_0_in : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal p_3_in20_in : STD_LOGIC;
  signal shift_reg : STD_LOGIC;
  signal \shift_reg[7]_i_3_n_0\ : STD_LOGIC;
  signal \shift_reg[7]_i_4_n_0\ : STD_LOGIC;
  signal \shift_reg_reg_n_0_[0]\ : STD_LOGIC;
  signal \shift_reg_reg_n_0_[1]\ : STD_LOGIC;
  signal \shift_reg_reg_n_0_[2]\ : STD_LOGIC;
  signal \shift_reg_reg_n_0_[3]\ : STD_LOGIC;
  signal \shift_reg_reg_n_0_[4]\ : STD_LOGIC;
  signal \shift_reg_reg_n_0_[5]\ : STD_LOGIC;
  signal \shift_reg_reg_n_0_[6]\ : STD_LOGIC;
  signal \state[0]_i_2_n_0\ : STD_LOGIC;
  signal \state[2]_i_2_n_0\ : STD_LOGIC;
  signal \state_reg_n_0_[0]\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \bit_index[0]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \bit_index[1]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \bit_index[2]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \div_count[1]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \div_count[2]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \div_count[2]_i_2\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of ready_INST_0 : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \shift_reg[0]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \shift_reg[1]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \shift_reg[2]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \shift_reg[3]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \shift_reg[4]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \shift_reg[5]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \shift_reg[6]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \shift_reg[7]_i_2\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \shift_reg[7]_i_3\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \shift_reg[7]_i_4\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \shift_reg[7]_i_5\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \state[0]_i_2\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \state[2]_i_1\ : label is "soft_lutpair3";
begin
  Q(0) <= \^q\(0);
  cs_n <= \^cs_n\;
  mi_last <= \^mi_last\;
  mi_valid_reg_0 <= \^mi_valid_reg_0\;
\bit_index[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => \state_reg_n_0_[0]\,
      I1 => \bit_index_reg_n_0_[0]\,
      O => \bit_index[0]_i_1_n_0\
    );
\bit_index[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"EB"
    )
        port map (
      I0 => \state_reg_n_0_[0]\,
      I1 => \bit_index_reg_n_0_[1]\,
      I2 => \bit_index_reg_n_0_[0]\,
      O => \bit_index[1]_i_1_n_0\
    );
\bit_index[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EEEB"
    )
        port map (
      I0 => \state_reg_n_0_[0]\,
      I1 => \bit_index_reg_n_0_[2]\,
      I2 => \bit_index_reg_n_0_[0]\,
      I3 => \bit_index_reg_n_0_[1]\,
      O => \bit_index[2]_i_1_n_0\
    );
\bit_index_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => shift_reg,
      CLR => \state[2]_i_2_n_0\,
      D => \bit_index[0]_i_1_n_0\,
      Q => \bit_index_reg_n_0_[0]\
    );
\bit_index_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => shift_reg,
      CLR => \state[2]_i_2_n_0\,
      D => \bit_index[1]_i_1_n_0\,
      Q => \bit_index_reg_n_0_[1]\
    );
\bit_index_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => shift_reg,
      CLR => \state[2]_i_2_n_0\,
      D => \bit_index[2]_i_1_n_0\,
      Q => \bit_index_reg_n_0_[2]\
    );
byte_last_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => last,
      I1 => byte_last6_out,
      I2 => byte_last,
      O => byte_last_i_1_n_0
    );
byte_last_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \state[2]_i_2_n_0\,
      D => byte_last_i_1_n_0,
      Q => byte_last
    );
cs_n_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4444FF7F44440040"
    )
        port map (
      I0 => \state_reg_n_0_[0]\,
      I1 => byte_last,
      I2 => cs_n_i_2_n_0,
      I3 => \shift_reg[7]_i_3_n_0\,
      I4 => byte_last6_out,
      I5 => \^cs_n\,
      O => cs_n_i_1_n_0
    );
cs_n_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00004000"
    )
        port map (
      I0 => \state_reg_n_0_[0]\,
      I1 => \div_count_reg_n_0_[1]\,
      I2 => \div_count_reg_n_0_[0]\,
      I3 => \div_count_reg_n_0_[2]\,
      I4 => p_3_in20_in,
      O => cs_n_i_2_n_0
    );
cs_n_reg: unisim.vcomponents.FDPE
     port map (
      C => clk,
      CE => '1',
      D => cs_n_i_1_n_0,
      PRE => \state[2]_i_2_n_0\,
      Q => \^cs_n\
    );
\div_count[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"34"
    )
        port map (
      I0 => \state_reg_n_0_[0]\,
      I1 => \div_count[2]_i_2_n_0\,
      I2 => \div_count_reg_n_0_[0]\,
      O => \div_count[0]_i_1_n_0\
    );
\div_count[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1F20"
    )
        port map (
      I0 => \div_count_reg_n_0_[0]\,
      I1 => \state_reg_n_0_[0]\,
      I2 => \div_count[2]_i_2_n_0\,
      I3 => \div_count_reg_n_0_[1]\,
      O => \div_count[1]_i_1_n_0\
    );
\div_count[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"07FF0800"
    )
        port map (
      I0 => \div_count_reg_n_0_[0]\,
      I1 => \div_count_reg_n_0_[1]\,
      I2 => \state_reg_n_0_[0]\,
      I3 => \div_count[2]_i_2_n_0\,
      I4 => \div_count_reg_n_0_[2]\,
      O => \div_count[2]_i_1_n_0\
    );
\div_count[2]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"D5DD5555"
    )
        port map (
      I0 => \state_reg_n_0_[0]\,
      I1 => reset_n,
      I2 => mi_ready,
      I3 => \^mi_valid_reg_0\,
      I4 => valid,
      O => \div_count[2]_i_2_n_0\
    );
\div_count_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \state[2]_i_2_n_0\,
      D => \div_count[0]_i_1_n_0\,
      Q => \div_count_reg_n_0_[0]\
    );
\div_count_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \state[2]_i_2_n_0\,
      D => \div_count[1]_i_1_n_0\,
      Q => \div_count_reg_n_0_[1]\
    );
\div_count_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \state[2]_i_2_n_0\,
      D => \div_count[2]_i_1_n_0\,
      Q => \div_count_reg_n_0_[2]\
    );
\mi_data[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000004000"
    )
        port map (
      I0 => p_3_in20_in,
      I1 => \div_count_reg_n_0_[2]\,
      I2 => \div_count_reg_n_0_[0]\,
      I3 => \div_count_reg_n_0_[1]\,
      I4 => \state_reg_n_0_[0]\,
      I5 => \shift_reg[7]_i_3_n_0\,
      O => mi_valid7_out
    );
\mi_data_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => mi_valid7_out,
      CLR => \state[2]_i_2_n_0\,
      D => mi_reg(0),
      Q => mi_data(0)
    );
\mi_data_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => mi_valid7_out,
      CLR => \state[2]_i_2_n_0\,
      D => mi_reg(1),
      Q => mi_data(1)
    );
\mi_data_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => mi_valid7_out,
      CLR => \state[2]_i_2_n_0\,
      D => mi_reg(2),
      Q => mi_data(2)
    );
\mi_data_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => mi_valid7_out,
      CLR => \state[2]_i_2_n_0\,
      D => mi_reg(3),
      Q => mi_data(3)
    );
\mi_data_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => mi_valid7_out,
      CLR => \state[2]_i_2_n_0\,
      D => mi_reg(4),
      Q => mi_data(4)
    );
\mi_data_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => mi_valid7_out,
      CLR => \state[2]_i_2_n_0\,
      D => mi_reg(5),
      Q => mi_data(5)
    );
\mi_data_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => mi_valid7_out,
      CLR => \state[2]_i_2_n_0\,
      D => mi_reg(6),
      Q => mi_data(6)
    );
\mi_data_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => mi_valid7_out,
      CLR => \state[2]_i_2_n_0\,
      D => mi_reg(7),
      Q => mi_data(7)
    );
mi_last_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3FAA3F3F00AA0000"
    )
        port map (
      I0 => byte_last,
      I1 => mi_ready,
      I2 => \^mi_valid_reg_0\,
      I3 => \shift_reg[7]_i_3_n_0\,
      I4 => cs_n_i_2_n_0,
      I5 => \^mi_last\,
      O => mi_last_i_1_n_0
    );
mi_last_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \state[2]_i_2_n_0\,
      D => mi_last_i_1_n_0,
      Q => \^mi_last\
    );
\mi_reg[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"40000000"
    )
        port map (
      I0 => \state_reg_n_0_[0]\,
      I1 => \div_count_reg_n_0_[1]\,
      I2 => \div_count_reg_n_0_[0]\,
      I3 => \div_count_reg_n_0_[2]\,
      I4 => p_3_in20_in,
      O => mi_reg_0(0)
    );
\mi_reg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => mi_reg_0(0),
      CLR => \state[2]_i_2_n_0\,
      D => miso,
      Q => mi_reg(0)
    );
\mi_reg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => mi_reg_0(0),
      CLR => \state[2]_i_2_n_0\,
      D => mi_reg(0),
      Q => mi_reg(1)
    );
\mi_reg_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => mi_reg_0(0),
      CLR => \state[2]_i_2_n_0\,
      D => mi_reg(1),
      Q => mi_reg(2)
    );
\mi_reg_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => mi_reg_0(0),
      CLR => \state[2]_i_2_n_0\,
      D => mi_reg(2),
      Q => mi_reg(3)
    );
\mi_reg_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => mi_reg_0(0),
      CLR => \state[2]_i_2_n_0\,
      D => mi_reg(3),
      Q => mi_reg(4)
    );
\mi_reg_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => mi_reg_0(0),
      CLR => \state[2]_i_2_n_0\,
      D => mi_reg(4),
      Q => mi_reg(5)
    );
\mi_reg_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => mi_reg_0(0),
      CLR => \state[2]_i_2_n_0\,
      D => mi_reg(5),
      Q => mi_reg(6)
    );
\mi_reg_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => mi_reg_0(0),
      CLR => \state[2]_i_2_n_0\,
      D => mi_reg(6),
      Q => mi_reg(7)
    );
mi_valid_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"444444444444444F"
    )
        port map (
      I0 => mi_ready,
      I1 => \^mi_valid_reg_0\,
      I2 => \shift_reg[7]_i_3_n_0\,
      I3 => \state_reg_n_0_[0]\,
      I4 => \shift_reg[7]_i_4_n_0\,
      I5 => p_3_in20_in,
      O => mi_valid_i_1_n_0
    );
mi_valid_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \state[2]_i_2_n_0\,
      D => mi_valid_i_1_n_0,
      Q => \^mi_valid_reg_0\
    );
ready_INST_0: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8088"
    )
        port map (
      I0 => \state_reg_n_0_[0]\,
      I1 => reset_n,
      I2 => mi_ready,
      I3 => \^mi_valid_reg_0\,
      O => ready
    );
\shift_reg[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \state_reg_n_0_[0]\,
      I1 => data(0),
      O => p_0_in(0)
    );
\shift_reg[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data(1),
      I1 => \state_reg_n_0_[0]\,
      I2 => \shift_reg_reg_n_0_[0]\,
      O => p_0_in(1)
    );
\shift_reg[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data(2),
      I1 => \state_reg_n_0_[0]\,
      I2 => \shift_reg_reg_n_0_[1]\,
      O => p_0_in(2)
    );
\shift_reg[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data(3),
      I1 => \state_reg_n_0_[0]\,
      I2 => \shift_reg_reg_n_0_[2]\,
      O => p_0_in(3)
    );
\shift_reg[4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data(4),
      I1 => \state_reg_n_0_[0]\,
      I2 => \shift_reg_reg_n_0_[3]\,
      O => p_0_in(4)
    );
\shift_reg[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data(5),
      I1 => \state_reg_n_0_[0]\,
      I2 => \shift_reg_reg_n_0_[4]\,
      O => p_0_in(5)
    );
\shift_reg[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data(6),
      I1 => \state_reg_n_0_[0]\,
      I2 => \shift_reg_reg_n_0_[5]\,
      O => p_0_in(6)
    );
\shift_reg[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFF0002"
    )
        port map (
      I0 => \shift_reg[7]_i_3_n_0\,
      I1 => \state_reg_n_0_[0]\,
      I2 => \shift_reg[7]_i_4_n_0\,
      I3 => p_3_in20_in,
      I4 => byte_last6_out,
      O => shift_reg
    );
\shift_reg[7]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data(7),
      I1 => \state_reg_n_0_[0]\,
      I2 => \shift_reg_reg_n_0_[6]\,
      O => p_0_in(7)
    );
\shift_reg[7]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => \bit_index_reg_n_0_[1]\,
      I1 => \bit_index_reg_n_0_[0]\,
      I2 => \bit_index_reg_n_0_[2]\,
      O => \shift_reg[7]_i_3_n_0\
    );
\shift_reg[7]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"7F"
    )
        port map (
      I0 => \div_count_reg_n_0_[1]\,
      I1 => \div_count_reg_n_0_[0]\,
      I2 => \div_count_reg_n_0_[2]\,
      O => \shift_reg[7]_i_4_n_0\
    );
\shift_reg[7]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"88080000"
    )
        port map (
      I0 => \state_reg_n_0_[0]\,
      I1 => valid,
      I2 => \^mi_valid_reg_0\,
      I3 => mi_ready,
      I4 => reset_n,
      O => byte_last6_out
    );
\shift_reg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => shift_reg,
      CLR => \state[2]_i_2_n_0\,
      D => p_0_in(0),
      Q => \shift_reg_reg_n_0_[0]\
    );
\shift_reg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => shift_reg,
      CLR => \state[2]_i_2_n_0\,
      D => p_0_in(1),
      Q => \shift_reg_reg_n_0_[1]\
    );
\shift_reg_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => shift_reg,
      CLR => \state[2]_i_2_n_0\,
      D => p_0_in(2),
      Q => \shift_reg_reg_n_0_[2]\
    );
\shift_reg_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => shift_reg,
      CLR => \state[2]_i_2_n_0\,
      D => p_0_in(3),
      Q => \shift_reg_reg_n_0_[3]\
    );
\shift_reg_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => shift_reg,
      CLR => \state[2]_i_2_n_0\,
      D => p_0_in(4),
      Q => \shift_reg_reg_n_0_[4]\
    );
\shift_reg_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => shift_reg,
      CLR => \state[2]_i_2_n_0\,
      D => p_0_in(5),
      Q => \shift_reg_reg_n_0_[5]\
    );
\shift_reg_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => shift_reg,
      CLR => \state[2]_i_2_n_0\,
      D => p_0_in(6),
      Q => \shift_reg_reg_n_0_[6]\
    );
\shift_reg_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => shift_reg,
      CLR => \state[2]_i_2_n_0\,
      D => p_0_in(7),
      Q => mosi
    );
\state[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF00000004"
    )
        port map (
      I0 => \shift_reg[7]_i_4_n_0\,
      I1 => \^q\(0),
      I2 => \bit_index_reg_n_0_[2]\,
      I3 => \bit_index_reg_n_0_[0]\,
      I4 => \bit_index_reg_n_0_[1]\,
      I5 => \state[0]_i_2_n_0\,
      O => next_state(0)
    );
\state[0]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"5DFF0000"
    )
        port map (
      I0 => valid,
      I1 => \^mi_valid_reg_0\,
      I2 => mi_ready,
      I3 => reset_n,
      I4 => \state_reg_n_0_[0]\,
      O => \state[0]_i_2_n_0\
    );
\state[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFAAEAEA"
    )
        port map (
      I0 => byte_last6_out,
      I1 => \^q\(0),
      I2 => \shift_reg[7]_i_3_n_0\,
      I3 => p_3_in20_in,
      I4 => \shift_reg[7]_i_4_n_0\,
      O => next_state(1)
    );
\state[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EAAA2AAA"
    )
        port map (
      I0 => \^q\(0),
      I1 => \div_count_reg_n_0_[1]\,
      I2 => \div_count_reg_n_0_[0]\,
      I3 => \div_count_reg_n_0_[2]\,
      I4 => p_3_in20_in,
      O => next_state(2)
    );
\state[2]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => reset_n,
      O => \state[2]_i_2_n_0\
    );
\state_reg[0]\: unisim.vcomponents.FDPE
     port map (
      C => clk,
      CE => '1',
      D => next_state(0),
      PRE => \state[2]_i_2_n_0\,
      Q => \state_reg_n_0_[0]\
    );
\state_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \state[2]_i_2_n_0\,
      D => next_state(1),
      Q => p_3_in20_in
    );
\state_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \state[2]_i_2_n_0\,
      D => next_state(2),
      Q => \^q\(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_spi_master_2_0 is
  port (
    clk : in STD_LOGIC;
    reset_n : in STD_LOGIC;
    data : in STD_LOGIC_VECTOR ( 7 downto 0 );
    valid : in STD_LOGIC;
    last : in STD_LOGIC;
    ready : out STD_LOGIC;
    sclk : out STD_LOGIC;
    mosi : out STD_LOGIC;
    miso : in STD_LOGIC;
    cs_n : out STD_LOGIC;
    mi_data : out STD_LOGIC_VECTOR ( 7 downto 0 );
    mi_valid : out STD_LOGIC;
    mi_last : out STD_LOGIC;
    mi_ready : in STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_spi_master_2_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_spi_master_2_0 : entity is "design_1_spi_master_2_0,spi_master,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of design_1_spi_master_2_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of design_1_spi_master_2_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of design_1_spi_master_2_0 : entity is "spi_master,Vivado 2025.2";
end design_1_spi_master_2_0;

architecture STRUCTURE of design_1_spi_master_2_0 is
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
inst: entity work.design_1_spi_master_2_0_spi_master
     port map (
      Q(0) => sclk,
      clk => clk,
      cs_n => cs_n,
      data(7 downto 0) => data(7 downto 0),
      last => last,
      mi_data(7 downto 0) => mi_data(7 downto 0),
      mi_last => mi_last,
      mi_ready => mi_ready,
      mi_valid_reg_0 => mi_valid,
      miso => miso,
      mosi => mosi,
      ready => ready,
      reset_n => reset_n,
      valid => valid
    );
end STRUCTURE;
