-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
-- Date        : Mon Dec  7 18:10:32 2026
-- Host        : fedora running 64-bit Fedora Linux 44 (Workstation Edition)
-- Command     : write_vhdl -force -mode funcsim
--               /home/alexolaru131/project_1/project_1.gen/sources_1/bd/design_1/ip/design_1_spi_master_1_0/design_1_spi_master_1_0_sim_netlist.vhdl
-- Design      : design_1_spi_master_1_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_spi_master_1_0_spi_master is
  port (
    mosi : out STD_LOGIC;
    mi_data : out STD_LOGIC_VECTOR ( 7 downto 0 );
    sclk_reg_0 : out STD_LOGIC;
    mi_valid_reg_0 : out STD_LOGIC;
    ready : out STD_LOGIC;
    cs : out STD_LOGIC;
    mi_last : out STD_LOGIC;
    clk : in STD_LOGIC;
    miso : in STD_LOGIC;
    rst : in STD_LOGIC;
    mi_ready : in STD_LOGIC;
    valid : in STD_LOGIC;
    data : in STD_LOGIC_VECTOR ( 7 downto 0 );
    last : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_spi_master_1_0_spi_master : entity is "spi_master";
end design_1_spi_master_1_0_spi_master;

architecture STRUCTURE of design_1_spi_master_1_0_spi_master is
  signal \bit_index[0]_i_1_n_0\ : STD_LOGIC;
  signal \bit_index[1]_i_1_n_0\ : STD_LOGIC;
  signal \bit_index[2]_i_1_n_0\ : STD_LOGIC;
  signal \bit_index_reg_n_0_[0]\ : STD_LOGIC;
  signal \bit_index_reg_n_0_[1]\ : STD_LOGIC;
  signal \bit_index_reg_n_0_[2]\ : STD_LOGIC;
  signal busy : STD_LOGIC;
  signal busy5_out : STD_LOGIC;
  signal busy_i_1_n_0 : STD_LOGIC;
  signal byte_last : STD_LOGIC;
  signal byte_last_i_1_n_0 : STD_LOGIC;
  signal \^cs\ : STD_LOGIC;
  signal cs_i_1_n_0 : STD_LOGIC;
  signal div_count : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal \div_count[0]_i_1_n_0\ : STD_LOGIC;
  signal \div_count[1]_i_1_n_0\ : STD_LOGIC;
  signal \div_count[2]_i_1_n_0\ : STD_LOGIC;
  signal \div_count[2]_i_2_n_0\ : STD_LOGIC;
  signal \^mi_last\ : STD_LOGIC;
  signal mi_last_i_1_n_0 : STD_LOGIC;
  signal mi_reg : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal mi_reg_0 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal mi_valid3_out : STD_LOGIC;
  signal mi_valid6_in : STD_LOGIC;
  signal mi_valid_i_1_n_0 : STD_LOGIC;
  signal \^mi_valid_reg_0\ : STD_LOGIC;
  signal sclk_i_1_n_0 : STD_LOGIC;
  signal sclk_i_2_n_0 : STD_LOGIC;
  signal \^sclk_reg_0\ : STD_LOGIC;
  signal shift_reg : STD_LOGIC;
  signal \shift_reg[0]_i_1_n_0\ : STD_LOGIC;
  signal \shift_reg[1]_i_1_n_0\ : STD_LOGIC;
  signal \shift_reg[2]_i_1_n_0\ : STD_LOGIC;
  signal \shift_reg[3]_i_1_n_0\ : STD_LOGIC;
  signal \shift_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \shift_reg[5]_i_1_n_0\ : STD_LOGIC;
  signal \shift_reg[6]_i_1_n_0\ : STD_LOGIC;
  signal \shift_reg[7]_i_2_n_0\ : STD_LOGIC;
  signal \shift_reg[7]_i_3_n_0\ : STD_LOGIC;
  signal \shift_reg_reg_n_0_[0]\ : STD_LOGIC;
  signal \shift_reg_reg_n_0_[1]\ : STD_LOGIC;
  signal \shift_reg_reg_n_0_[2]\ : STD_LOGIC;
  signal \shift_reg_reg_n_0_[3]\ : STD_LOGIC;
  signal \shift_reg_reg_n_0_[4]\ : STD_LOGIC;
  signal \shift_reg_reg_n_0_[5]\ : STD_LOGIC;
  signal \shift_reg_reg_n_0_[6]\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \bit_index[0]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \bit_index[1]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \bit_index[2]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \div_count[1]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \div_count[2]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \div_count[2]_i_2\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of ready_INST_0 : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of sclk_i_1 : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \shift_reg[0]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \shift_reg[1]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \shift_reg[2]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \shift_reg[3]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \shift_reg[4]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \shift_reg[5]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \shift_reg[6]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \shift_reg[7]_i_2\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \shift_reg[7]_i_3\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \shift_reg[7]_i_4\ : label is "soft_lutpair2";
begin
  cs <= \^cs\;
  mi_last <= \^mi_last\;
  mi_valid_reg_0 <= \^mi_valid_reg_0\;
  sclk_reg_0 <= \^sclk_reg_0\;
\bit_index[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => busy,
      I1 => \bit_index_reg_n_0_[0]\,
      O => \bit_index[0]_i_1_n_0\
    );
\bit_index[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D7"
    )
        port map (
      I0 => busy,
      I1 => \bit_index_reg_n_0_[0]\,
      I2 => \bit_index_reg_n_0_[1]\,
      O => \bit_index[1]_i_1_n_0\
    );
\bit_index[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"DDD7"
    )
        port map (
      I0 => busy,
      I1 => \bit_index_reg_n_0_[2]\,
      I2 => \bit_index_reg_n_0_[1]\,
      I3 => \bit_index_reg_n_0_[0]\,
      O => \bit_index[2]_i_1_n_0\
    );
\bit_index_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => shift_reg,
      CLR => sclk_i_2_n_0,
      D => \bit_index[0]_i_1_n_0\,
      Q => \bit_index_reg_n_0_[0]\
    );
\bit_index_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => shift_reg,
      CLR => sclk_i_2_n_0,
      D => \bit_index[1]_i_1_n_0\,
      Q => \bit_index_reg_n_0_[1]\
    );
\bit_index_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => shift_reg,
      CLR => sclk_i_2_n_0,
      D => \bit_index[2]_i_1_n_0\,
      Q => \bit_index_reg_n_0_[2]\
    );
busy_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFEFFFFFF0000"
    )
        port map (
      I0 => \bit_index_reg_n_0_[0]\,
      I1 => \bit_index_reg_n_0_[1]\,
      I2 => \bit_index_reg_n_0_[2]\,
      I3 => \shift_reg[7]_i_3_n_0\,
      I4 => busy5_out,
      I5 => busy,
      O => busy_i_1_n_0
    );
busy_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => sclk_i_2_n_0,
      D => busy_i_1_n_0,
      Q => busy
    );
byte_last_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => last,
      I1 => busy5_out,
      I2 => byte_last,
      O => byte_last_i_1_n_0
    );
byte_last_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => sclk_i_2_n_0,
      D => byte_last_i_1_n_0,
      Q => byte_last
    );
cs_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AA00BFFFAA008000"
    )
        port map (
      I0 => busy,
      I1 => \shift_reg[7]_i_3_n_0\,
      I2 => mi_valid6_in,
      I3 => byte_last,
      I4 => busy5_out,
      I5 => \^cs\,
      O => cs_i_1_n_0
    );
cs_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => \bit_index_reg_n_0_[0]\,
      I1 => \bit_index_reg_n_0_[1]\,
      I2 => \bit_index_reg_n_0_[2]\,
      O => mi_valid6_in
    );
cs_reg: unisim.vcomponents.FDPE
     port map (
      C => clk,
      CE => '1',
      D => cs_i_1_n_0,
      PRE => sclk_i_2_n_0,
      Q => \^cs\
    );
\div_count[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"38"
    )
        port map (
      I0 => busy,
      I1 => \div_count[2]_i_2_n_0\,
      I2 => div_count(0),
      O => \div_count[0]_i_1_n_0\
    );
\div_count[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F80"
    )
        port map (
      I0 => busy,
      I1 => div_count(0),
      I2 => \div_count[2]_i_2_n_0\,
      I3 => div_count(1),
      O => \div_count[1]_i_1_n_0\
    );
\div_count[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"2AFF8000"
    )
        port map (
      I0 => busy,
      I1 => div_count(1),
      I2 => div_count(0),
      I3 => \div_count[2]_i_2_n_0\,
      I4 => div_count(2),
      O => \div_count[2]_i_1_n_0\
    );
\div_count[2]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFA200"
    )
        port map (
      I0 => rst,
      I1 => \^mi_valid_reg_0\,
      I2 => mi_ready,
      I3 => valid,
      I4 => busy,
      O => \div_count[2]_i_2_n_0\
    );
\div_count_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => sclk_i_2_n_0,
      D => \div_count[0]_i_1_n_0\,
      Q => div_count(0)
    );
\div_count_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => sclk_i_2_n_0,
      D => \div_count[1]_i_1_n_0\,
      Q => div_count(1)
    );
\div_count_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => sclk_i_2_n_0,
      D => \div_count[2]_i_1_n_0\,
      Q => div_count(2)
    );
\mi_data[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => \^sclk_reg_0\,
      I1 => div_count(2),
      I2 => busy,
      I3 => div_count(0),
      I4 => div_count(1),
      I5 => mi_valid6_in,
      O => mi_valid3_out
    );
\mi_data_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => mi_valid3_out,
      CLR => sclk_i_2_n_0,
      D => mi_reg(0),
      Q => mi_data(0)
    );
\mi_data_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => mi_valid3_out,
      CLR => sclk_i_2_n_0,
      D => mi_reg(1),
      Q => mi_data(1)
    );
\mi_data_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => mi_valid3_out,
      CLR => sclk_i_2_n_0,
      D => mi_reg(2),
      Q => mi_data(2)
    );
\mi_data_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => mi_valid3_out,
      CLR => sclk_i_2_n_0,
      D => mi_reg(3),
      Q => mi_data(3)
    );
\mi_data_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => mi_valid3_out,
      CLR => sclk_i_2_n_0,
      D => mi_reg(4),
      Q => mi_data(4)
    );
\mi_data_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => mi_valid3_out,
      CLR => sclk_i_2_n_0,
      D => mi_reg(5),
      Q => mi_data(5)
    );
\mi_data_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => mi_valid3_out,
      CLR => sclk_i_2_n_0,
      D => mi_reg(6),
      Q => mi_data(6)
    );
\mi_data_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => mi_valid3_out,
      CLR => sclk_i_2_n_0,
      D => mi_reg(7),
      Q => mi_data(7)
    );
mi_last_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AA3F3F3FAA000000"
    )
        port map (
      I0 => byte_last,
      I1 => mi_ready,
      I2 => \^mi_valid_reg_0\,
      I3 => mi_valid6_in,
      I4 => \shift_reg[7]_i_3_n_0\,
      I5 => \^mi_last\,
      O => mi_last_i_1_n_0
    );
mi_last_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => sclk_i_2_n_0,
      D => mi_last_i_1_n_0,
      Q => \^mi_last\
    );
\mi_reg[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00008000"
    )
        port map (
      I0 => div_count(1),
      I1 => div_count(0),
      I2 => busy,
      I3 => div_count(2),
      I4 => \^sclk_reg_0\,
      O => mi_reg_0(0)
    );
\mi_reg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => mi_reg_0(0),
      CLR => sclk_i_2_n_0,
      D => miso,
      Q => mi_reg(0)
    );
\mi_reg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => mi_reg_0(0),
      CLR => sclk_i_2_n_0,
      D => mi_reg(0),
      Q => mi_reg(1)
    );
\mi_reg_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => mi_reg_0(0),
      CLR => sclk_i_2_n_0,
      D => mi_reg(1),
      Q => mi_reg(2)
    );
\mi_reg_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => mi_reg_0(0),
      CLR => sclk_i_2_n_0,
      D => mi_reg(2),
      Q => mi_reg(3)
    );
\mi_reg_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => mi_reg_0(0),
      CLR => sclk_i_2_n_0,
      D => mi_reg(3),
      Q => mi_reg(4)
    );
\mi_reg_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => mi_reg_0(0),
      CLR => sclk_i_2_n_0,
      D => mi_reg(4),
      Q => mi_reg(5)
    );
\mi_reg_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => mi_reg_0(0),
      CLR => sclk_i_2_n_0,
      D => mi_reg(5),
      Q => mi_reg(6)
    );
\mi_reg_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => mi_reg_0(0),
      CLR => sclk_i_2_n_0,
      D => mi_reg(6),
      Q => mi_reg(7)
    );
mi_valid_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4444444F44444444"
    )
        port map (
      I0 => mi_ready,
      I1 => \^mi_valid_reg_0\,
      I2 => \bit_index_reg_n_0_[0]\,
      I3 => \bit_index_reg_n_0_[1]\,
      I4 => \bit_index_reg_n_0_[2]\,
      I5 => \shift_reg[7]_i_3_n_0\,
      O => mi_valid_i_1_n_0
    );
mi_valid_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => sclk_i_2_n_0,
      D => mi_valid_i_1_n_0,
      Q => \^mi_valid_reg_0\
    );
ready_INST_0: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4404"
    )
        port map (
      I0 => busy,
      I1 => rst,
      I2 => \^mi_valid_reg_0\,
      I3 => mi_ready,
      O => ready
    );
sclk_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF8000"
    )
        port map (
      I0 => div_count(2),
      I1 => div_count(0),
      I2 => div_count(1),
      I3 => busy,
      I4 => \^sclk_reg_0\,
      O => sclk_i_1_n_0
    );
sclk_i_2: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => rst,
      O => sclk_i_2_n_0
    );
sclk_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => sclk_i_2_n_0,
      D => sclk_i_1_n_0,
      Q => \^sclk_reg_0\
    );
\shift_reg[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => data(0),
      I1 => busy,
      O => \shift_reg[0]_i_1_n_0\
    );
\shift_reg[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \shift_reg_reg_n_0_[0]\,
      I1 => busy,
      I2 => data(1),
      O => \shift_reg[1]_i_1_n_0\
    );
\shift_reg[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \shift_reg_reg_n_0_[1]\,
      I1 => busy,
      I2 => data(2),
      O => \shift_reg[2]_i_1_n_0\
    );
\shift_reg[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \shift_reg_reg_n_0_[2]\,
      I1 => busy,
      I2 => data(3),
      O => \shift_reg[3]_i_1_n_0\
    );
\shift_reg[4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \shift_reg_reg_n_0_[3]\,
      I1 => busy,
      I2 => data(4),
      O => \shift_reg[4]_i_1_n_0\
    );
\shift_reg[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \shift_reg_reg_n_0_[4]\,
      I1 => busy,
      I2 => data(5),
      O => \shift_reg[5]_i_1_n_0\
    );
\shift_reg[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \shift_reg_reg_n_0_[5]\,
      I1 => busy,
      I2 => data(6),
      O => \shift_reg[6]_i_1_n_0\
    );
\shift_reg[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFE00"
    )
        port map (
      I0 => \bit_index_reg_n_0_[0]\,
      I1 => \bit_index_reg_n_0_[1]\,
      I2 => \bit_index_reg_n_0_[2]\,
      I3 => \shift_reg[7]_i_3_n_0\,
      I4 => busy5_out,
      O => shift_reg
    );
\shift_reg[7]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \shift_reg_reg_n_0_[6]\,
      I1 => busy,
      I2 => data(7),
      O => \shift_reg[7]_i_2_n_0\
    );
\shift_reg[7]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => div_count(1),
      I1 => div_count(0),
      I2 => busy,
      I3 => div_count(2),
      I4 => \^sclk_reg_0\,
      O => \shift_reg[7]_i_3_n_0\
    );
\shift_reg[7]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000A200"
    )
        port map (
      I0 => rst,
      I1 => \^mi_valid_reg_0\,
      I2 => mi_ready,
      I3 => valid,
      I4 => busy,
      O => busy5_out
    );
\shift_reg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => shift_reg,
      CLR => sclk_i_2_n_0,
      D => \shift_reg[0]_i_1_n_0\,
      Q => \shift_reg_reg_n_0_[0]\
    );
\shift_reg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => shift_reg,
      CLR => sclk_i_2_n_0,
      D => \shift_reg[1]_i_1_n_0\,
      Q => \shift_reg_reg_n_0_[1]\
    );
\shift_reg_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => shift_reg,
      CLR => sclk_i_2_n_0,
      D => \shift_reg[2]_i_1_n_0\,
      Q => \shift_reg_reg_n_0_[2]\
    );
\shift_reg_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => shift_reg,
      CLR => sclk_i_2_n_0,
      D => \shift_reg[3]_i_1_n_0\,
      Q => \shift_reg_reg_n_0_[3]\
    );
\shift_reg_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => shift_reg,
      CLR => sclk_i_2_n_0,
      D => \shift_reg[4]_i_1_n_0\,
      Q => \shift_reg_reg_n_0_[4]\
    );
\shift_reg_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => shift_reg,
      CLR => sclk_i_2_n_0,
      D => \shift_reg[5]_i_1_n_0\,
      Q => \shift_reg_reg_n_0_[5]\
    );
\shift_reg_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => shift_reg,
      CLR => sclk_i_2_n_0,
      D => \shift_reg[6]_i_1_n_0\,
      Q => \shift_reg_reg_n_0_[6]\
    );
\shift_reg_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => shift_reg,
      CLR => sclk_i_2_n_0,
      D => \shift_reg[7]_i_2_n_0\,
      Q => mosi
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_spi_master_1_0 is
  port (
    clk : in STD_LOGIC;
    rst : in STD_LOGIC;
    data : in STD_LOGIC_VECTOR ( 7 downto 0 );
    valid : in STD_LOGIC;
    last : in STD_LOGIC;
    ready : out STD_LOGIC;
    sclk : out STD_LOGIC;
    mosi : out STD_LOGIC;
    miso : in STD_LOGIC;
    cs : out STD_LOGIC;
    mi_data : out STD_LOGIC_VECTOR ( 7 downto 0 );
    mi_valid : out STD_LOGIC;
    mi_last : out STD_LOGIC;
    mi_ready : in STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_spi_master_1_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_spi_master_1_0 : entity is "design_1_spi_master_1_0,spi_master,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of design_1_spi_master_1_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of design_1_spi_master_1_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of design_1_spi_master_1_0 : entity is "spi_master,Vivado 2025.2";
end design_1_spi_master_1_0;

architecture STRUCTURE of design_1_spi_master_1_0 is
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
inst: entity work.design_1_spi_master_1_0_spi_master
     port map (
      clk => clk,
      cs => cs,
      data(7 downto 0) => data(7 downto 0),
      last => last,
      mi_data(7 downto 0) => mi_data(7 downto 0),
      mi_last => mi_last,
      mi_ready => mi_ready,
      mi_valid_reg_0 => mi_valid,
      miso => miso,
      mosi => mosi,
      ready => ready,
      rst => rst,
      sclk_reg_0 => sclk,
      valid => valid
    );
end STRUCTURE;
