-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
-- Date        : Tue Dec  8 19:56:35 2026
-- Host        : fedora running 64-bit Fedora Linux 44 (Workstation Edition)
-- Command     : write_vhdl -force -mode funcsim
--               /home/alexolaru131/Parallel-Processors/fpga/fpga.gen/sources_1/bd/design_1/ip/design_1_rgb_0_0/design_1_rgb_0_0_sim_netlist.vhdl
-- Design      : design_1_rgb_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_rgb_0_0_rgb is
  port (
    rgb_led : out STD_LOGIC_VECTOR ( 2 downto 0 );
    clk : in STD_LOGIC;
    reset_n : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_rgb_0_0_rgb : entity is "rgb";
end design_1_rgb_0_0_rgb;

architecture STRUCTURE of design_1_rgb_0_0_rgb is
  signal blend : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \blend[0]_i_1_n_0\ : STD_LOGIC;
  signal \blend[1]_i_1_n_0\ : STD_LOGIC;
  signal \blend[2]_i_1_n_0\ : STD_LOGIC;
  signal \blend[3]_i_1_n_0\ : STD_LOGIC;
  signal \blend[4]_i_1_n_0\ : STD_LOGIC;
  signal \blend[5]_i_1_n_0\ : STD_LOGIC;
  signal \blend[6]_i_1_n_0\ : STD_LOGIC;
  signal \blend[7]_i_2_n_0\ : STD_LOGIC;
  signal \blend_reg_n_0_[0]\ : STD_LOGIC;
  signal \blend_reg_n_0_[1]\ : STD_LOGIC;
  signal \blend_reg_n_0_[2]\ : STD_LOGIC;
  signal \blend_reg_n_0_[3]\ : STD_LOGIC;
  signal \blend_reg_n_0_[4]\ : STD_LOGIC;
  signal \blend_reg_n_0_[5]\ : STD_LOGIC;
  signal \blend_reg_n_0_[6]\ : STD_LOGIC;
  signal \blend_reg_n_0_[7]\ : STD_LOGIC;
  signal data0 : STD_LOGIC_VECTOR ( 17 downto 1 );
  signal fade_timer : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \fade_timer0_carry__0_n_0\ : STD_LOGIC;
  signal \fade_timer0_carry__0_n_1\ : STD_LOGIC;
  signal \fade_timer0_carry__0_n_2\ : STD_LOGIC;
  signal \fade_timer0_carry__0_n_3\ : STD_LOGIC;
  signal \fade_timer0_carry__1_n_0\ : STD_LOGIC;
  signal \fade_timer0_carry__1_n_1\ : STD_LOGIC;
  signal \fade_timer0_carry__1_n_2\ : STD_LOGIC;
  signal \fade_timer0_carry__1_n_3\ : STD_LOGIC;
  signal \fade_timer0_carry__2_n_0\ : STD_LOGIC;
  signal \fade_timer0_carry__2_n_1\ : STD_LOGIC;
  signal \fade_timer0_carry__2_n_2\ : STD_LOGIC;
  signal \fade_timer0_carry__2_n_3\ : STD_LOGIC;
  signal fade_timer0_carry_n_0 : STD_LOGIC;
  signal fade_timer0_carry_n_1 : STD_LOGIC;
  signal fade_timer0_carry_n_2 : STD_LOGIC;
  signal fade_timer0_carry_n_3 : STD_LOGIC;
  signal \fade_timer[17]_i_2_n_0\ : STD_LOGIC;
  signal \fade_timer[17]_i_3_n_0\ : STD_LOGIC;
  signal \fade_timer[17]_i_4_n_0\ : STD_LOGIC;
  signal \fade_timer[17]_i_5_n_0\ : STD_LOGIC;
  signal \fade_timer[17]_i_6_n_0\ : STD_LOGIC;
  signal \fade_timer[17]_i_7_n_0\ : STD_LOGIC;
  signal fade_timer_0 : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \i__carry_i_1__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_1_n_0\ : STD_LOGIC;
  signal \i__carry_i_2__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_2_n_0\ : STD_LOGIC;
  signal \i__carry_i_3__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_3_n_0\ : STD_LOGIC;
  signal \i__carry_i_4__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_4_n_0\ : STD_LOGIC;
  signal \i__carry_i_5__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_5_n_0\ : STD_LOGIC;
  signal \i__carry_i_6__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_6_n_0\ : STD_LOGIC;
  signal \i__carry_i_7__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_7_n_0\ : STD_LOGIC;
  signal \i__carry_i_8__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_8_n_0\ : STD_LOGIC;
  signal p_0_in : STD_LOGIC_VECTOR ( 7 downto 1 );
  signal \p_0_in__0\ : STD_LOGIC_VECTOR ( 7 downto 1 );
  signal \p_0_in__1\ : STD_LOGIC_VECTOR ( 7 downto 1 );
  signal rgb_led2 : STD_LOGIC;
  signal rgb_led21_in : STD_LOGIC;
  signal rgb_led24_in : STD_LOGIC;
  signal rgb_led2_carry_i_1_n_0 : STD_LOGIC;
  signal rgb_led2_carry_i_2_n_0 : STD_LOGIC;
  signal rgb_led2_carry_i_3_n_0 : STD_LOGIC;
  signal rgb_led2_carry_i_4_n_0 : STD_LOGIC;
  signal rgb_led2_carry_i_5_n_0 : STD_LOGIC;
  signal rgb_led2_carry_i_6_n_0 : STD_LOGIC;
  signal rgb_led2_carry_i_7_n_0 : STD_LOGIC;
  signal rgb_led2_carry_i_8_n_0 : STD_LOGIC;
  signal rgb_led2_carry_n_1 : STD_LOGIC;
  signal rgb_led2_carry_n_2 : STD_LOGIC;
  signal rgb_led2_carry_n_3 : STD_LOGIC;
  signal \rgb_led2_inferred__0/i__carry_n_1\ : STD_LOGIC;
  signal \rgb_led2_inferred__0/i__carry_n_2\ : STD_LOGIC;
  signal \rgb_led2_inferred__0/i__carry_n_3\ : STD_LOGIC;
  signal \rgb_led2_inferred__1/i__carry_n_1\ : STD_LOGIC;
  signal \rgb_led2_inferred__1/i__carry_n_2\ : STD_LOGIC;
  signal \rgb_led2_inferred__1/i__carry_n_3\ : STD_LOGIC;
  signal \rgb_led[0]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \rgb_led[0]_INST_0_i_2_n_0\ : STD_LOGIC;
  signal \rgb_led[0]_INST_0_i_3_n_0\ : STD_LOGIC;
  signal \rgb_led[0]_INST_0_i_4_n_0\ : STD_LOGIC;
  signal \rgb_led[1]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \rgb_led[1]_INST_0_i_2_n_0\ : STD_LOGIC;
  signal \rgb_led[1]_INST_0_i_3_n_0\ : STD_LOGIC;
  signal \rgb_led[2]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \rgb_led[2]_INST_0_i_2_n_0\ : STD_LOGIC;
  signal \rgb_led[2]_INST_0_i_3_n_0\ : STD_LOGIC;
  signal \segment[0]_i_1_n_0\ : STD_LOGIC;
  signal \segment[1]_i_1_n_0\ : STD_LOGIC;
  signal \segment_reg_n_0_[0]\ : STD_LOGIC;
  signal \segment_reg_n_0_[1]\ : STD_LOGIC;
  signal \value_b[0]_i_1_n_0\ : STD_LOGIC;
  signal \value_b[7]_i_2_n_0\ : STD_LOGIC;
  signal value_b_reg : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \value_g[0]_i_1_n_0\ : STD_LOGIC;
  signal \value_g[7]_i_2_n_0\ : STD_LOGIC;
  signal value_g_reg : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \value_r[0]_i_1_n_0\ : STD_LOGIC;
  signal \value_r[7]_i_2_n_0\ : STD_LOGIC;
  signal value_r_reg : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \NLW_fade_timer0_carry__3_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_fade_timer0_carry__3_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal NLW_rgb_led2_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_rgb_led2_inferred__0/i__carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_rgb_led2_inferred__1/i__carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \blend[0]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \blend[1]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \blend[2]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \blend[3]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \blend[7]_i_2\ : label is "soft_lutpair8";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of fade_timer0_carry : label is 35;
  attribute ADDER_THRESHOLD of \fade_timer0_carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \fade_timer0_carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \fade_timer0_carry__2\ : label is 35;
  attribute ADDER_THRESHOLD of \fade_timer0_carry__3\ : label is 35;
  attribute SOFT_HLUTNM of \fade_timer[10]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \fade_timer[11]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \fade_timer[12]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \fade_timer[13]_i_1\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \fade_timer[14]_i_1\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \fade_timer[15]_i_1\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \fade_timer[16]_i_1\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \fade_timer[1]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \fade_timer[2]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \fade_timer[3]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \fade_timer[4]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \fade_timer[5]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \fade_timer[6]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \fade_timer[7]_i_1\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \fade_timer[8]_i_1\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \fade_timer[9]_i_1\ : label is "soft_lutpair20";
  attribute COMPARATOR_THRESHOLD : integer;
  attribute COMPARATOR_THRESHOLD of rgb_led2_carry : label is 11;
  attribute COMPARATOR_THRESHOLD of \rgb_led2_inferred__0/i__carry\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \rgb_led2_inferred__1/i__carry\ : label is 11;
  attribute SOFT_HLUTNM of \rgb_led[0]_INST_0_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \rgb_led[1]_INST_0_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \rgb_led[1]_INST_0_i_2\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \rgb_led[2]_INST_0_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \rgb_led[2]_INST_0_i_2\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \segment[0]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \segment[1]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \value_b[0]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \value_b[1]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \value_b[2]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \value_b[3]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \value_b[4]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \value_b[7]_i_2\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \value_g[0]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \value_g[1]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \value_g[2]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \value_g[3]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \value_g[4]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \value_g[7]_i_2\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \value_r[0]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \value_r[1]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \value_r[2]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \value_r[3]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \value_r[4]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \value_r[6]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \value_r[7]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \value_r[7]_i_2\ : label is "soft_lutpair4";
begin
\blend[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \blend_reg_n_0_[0]\,
      O => \blend[0]_i_1_n_0\
    );
\blend[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => \rgb_led[0]_INST_0_i_1_n_0\,
      I1 => \blend_reg_n_0_[1]\,
      I2 => \blend_reg_n_0_[0]\,
      O => \blend[1]_i_1_n_0\
    );
\blend[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2888"
    )
        port map (
      I0 => \rgb_led[0]_INST_0_i_1_n_0\,
      I1 => \blend_reg_n_0_[2]\,
      I2 => \blend_reg_n_0_[0]\,
      I3 => \blend_reg_n_0_[1]\,
      O => \blend[2]_i_1_n_0\
    );
\blend[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"28888888"
    )
        port map (
      I0 => \rgb_led[0]_INST_0_i_1_n_0\,
      I1 => \blend_reg_n_0_[3]\,
      I2 => \blend_reg_n_0_[2]\,
      I3 => \blend_reg_n_0_[1]\,
      I4 => \blend_reg_n_0_[0]\,
      O => \blend[3]_i_1_n_0\
    );
\blend[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2888888888888888"
    )
        port map (
      I0 => \rgb_led[0]_INST_0_i_1_n_0\,
      I1 => \blend_reg_n_0_[4]\,
      I2 => \blend_reg_n_0_[3]\,
      I3 => \blend_reg_n_0_[2]\,
      I4 => \blend_reg_n_0_[1]\,
      I5 => \blend_reg_n_0_[0]\,
      O => \blend[4]_i_1_n_0\
    );
\blend[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFF8000FFFF0000"
    )
        port map (
      I0 => \blend_reg_n_0_[3]\,
      I1 => \blend_reg_n_0_[2]\,
      I2 => \blend_reg_n_0_[1]\,
      I3 => \blend_reg_n_0_[0]\,
      I4 => \blend_reg_n_0_[5]\,
      I5 => \blend_reg_n_0_[4]\,
      O => \blend[5]_i_1_n_0\
    );
\blend[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \blend_reg_n_0_[6]\,
      I1 => \rgb_led[0]_INST_0_i_3_n_0\,
      O => \blend[6]_i_1_n_0\
    );
\blend[7]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \fade_timer[17]_i_3_n_0\,
      O => blend(0)
    );
\blend[7]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A6"
    )
        port map (
      I0 => \blend_reg_n_0_[7]\,
      I1 => \blend_reg_n_0_[6]\,
      I2 => \rgb_led[0]_INST_0_i_3_n_0\,
      O => \blend[7]_i_2_n_0\
    );
\blend_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => blend(0),
      CLR => \fade_timer[17]_i_2_n_0\,
      D => \blend[0]_i_1_n_0\,
      Q => \blend_reg_n_0_[0]\
    );
\blend_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => blend(0),
      CLR => \fade_timer[17]_i_2_n_0\,
      D => \blend[1]_i_1_n_0\,
      Q => \blend_reg_n_0_[1]\
    );
\blend_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => blend(0),
      CLR => \fade_timer[17]_i_2_n_0\,
      D => \blend[2]_i_1_n_0\,
      Q => \blend_reg_n_0_[2]\
    );
\blend_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => blend(0),
      CLR => \fade_timer[17]_i_2_n_0\,
      D => \blend[3]_i_1_n_0\,
      Q => \blend_reg_n_0_[3]\
    );
\blend_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => blend(0),
      CLR => \fade_timer[17]_i_2_n_0\,
      D => \blend[4]_i_1_n_0\,
      Q => \blend_reg_n_0_[4]\
    );
\blend_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => blend(0),
      CLR => \fade_timer[17]_i_2_n_0\,
      D => \blend[5]_i_1_n_0\,
      Q => \blend_reg_n_0_[5]\
    );
\blend_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => blend(0),
      CLR => \fade_timer[17]_i_2_n_0\,
      D => \blend[6]_i_1_n_0\,
      Q => \blend_reg_n_0_[6]\
    );
\blend_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => blend(0),
      CLR => \fade_timer[17]_i_2_n_0\,
      D => \blend[7]_i_2_n_0\,
      Q => \blend_reg_n_0_[7]\
    );
fade_timer0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => fade_timer0_carry_n_0,
      CO(2) => fade_timer0_carry_n_1,
      CO(1) => fade_timer0_carry_n_2,
      CO(0) => fade_timer0_carry_n_3,
      CYINIT => fade_timer(0),
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => data0(4 downto 1),
      S(3 downto 0) => fade_timer(4 downto 1)
    );
\fade_timer0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => fade_timer0_carry_n_0,
      CO(3) => \fade_timer0_carry__0_n_0\,
      CO(2) => \fade_timer0_carry__0_n_1\,
      CO(1) => \fade_timer0_carry__0_n_2\,
      CO(0) => \fade_timer0_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => data0(8 downto 5),
      S(3 downto 0) => fade_timer(8 downto 5)
    );
\fade_timer0_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \fade_timer0_carry__0_n_0\,
      CO(3) => \fade_timer0_carry__1_n_0\,
      CO(2) => \fade_timer0_carry__1_n_1\,
      CO(1) => \fade_timer0_carry__1_n_2\,
      CO(0) => \fade_timer0_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => data0(12 downto 9),
      S(3 downto 0) => fade_timer(12 downto 9)
    );
\fade_timer0_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \fade_timer0_carry__1_n_0\,
      CO(3) => \fade_timer0_carry__2_n_0\,
      CO(2) => \fade_timer0_carry__2_n_1\,
      CO(1) => \fade_timer0_carry__2_n_2\,
      CO(0) => \fade_timer0_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => data0(16 downto 13),
      S(3 downto 0) => fade_timer(16 downto 13)
    );
\fade_timer0_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \fade_timer0_carry__2_n_0\,
      CO(3 downto 0) => \NLW_fade_timer0_carry__3_CO_UNCONNECTED\(3 downto 0),
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 1) => \NLW_fade_timer0_carry__3_O_UNCONNECTED\(3 downto 1),
      O(0) => data0(17),
      S(3 downto 1) => B"000",
      S(0) => fade_timer(17)
    );
\fade_timer[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => fade_timer(0),
      O => fade_timer_0(0)
    );
\fade_timer[10]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \fade_timer[17]_i_3_n_0\,
      I1 => data0(10),
      O => fade_timer_0(10)
    );
\fade_timer[11]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \fade_timer[17]_i_3_n_0\,
      I1 => data0(11),
      O => fade_timer_0(11)
    );
\fade_timer[12]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \fade_timer[17]_i_3_n_0\,
      I1 => data0(12),
      O => fade_timer_0(12)
    );
\fade_timer[13]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \fade_timer[17]_i_3_n_0\,
      I1 => data0(13),
      O => fade_timer_0(13)
    );
\fade_timer[14]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \fade_timer[17]_i_3_n_0\,
      I1 => data0(14),
      O => fade_timer_0(14)
    );
\fade_timer[15]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \fade_timer[17]_i_3_n_0\,
      I1 => data0(15),
      O => fade_timer_0(15)
    );
\fade_timer[16]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \fade_timer[17]_i_3_n_0\,
      I1 => data0(16),
      O => fade_timer_0(16)
    );
\fade_timer[17]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \fade_timer[17]_i_3_n_0\,
      I1 => data0(17),
      O => fade_timer_0(17)
    );
\fade_timer[17]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => reset_n,
      O => \fade_timer[17]_i_2_n_0\
    );
\fade_timer[17]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \fade_timer[17]_i_4_n_0\,
      I1 => \fade_timer[17]_i_5_n_0\,
      I2 => \fade_timer[17]_i_6_n_0\,
      I3 => \fade_timer[17]_i_7_n_0\,
      O => \fade_timer[17]_i_3_n_0\
    );
\fade_timer[17]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFF7"
    )
        port map (
      I0 => fade_timer(3),
      I1 => fade_timer(2),
      I2 => fade_timer(5),
      I3 => fade_timer(4),
      O => \fade_timer[17]_i_4_n_0\
    );
\fade_timer[17]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFFFFFFFFFF"
    )
        port map (
      I0 => fade_timer(16),
      I1 => fade_timer(17),
      I2 => fade_timer(14),
      I3 => fade_timer(15),
      I4 => fade_timer(1),
      I5 => fade_timer(0),
      O => \fade_timer[17]_i_5_n_0\
    );
\fade_timer[17]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFEF"
    )
        port map (
      I0 => fade_timer(11),
      I1 => fade_timer(10),
      I2 => fade_timer(12),
      I3 => fade_timer(13),
      O => \fade_timer[17]_i_6_n_0\
    );
\fade_timer[17]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFD"
    )
        port map (
      I0 => fade_timer(7),
      I1 => fade_timer(6),
      I2 => fade_timer(9),
      I3 => fade_timer(8),
      O => \fade_timer[17]_i_7_n_0\
    );
\fade_timer[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \fade_timer[17]_i_3_n_0\,
      I1 => data0(1),
      O => fade_timer_0(1)
    );
\fade_timer[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \fade_timer[17]_i_3_n_0\,
      I1 => data0(2),
      O => fade_timer_0(2)
    );
\fade_timer[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \fade_timer[17]_i_3_n_0\,
      I1 => data0(3),
      O => fade_timer_0(3)
    );
\fade_timer[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \fade_timer[17]_i_3_n_0\,
      I1 => data0(4),
      O => fade_timer_0(4)
    );
\fade_timer[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \fade_timer[17]_i_3_n_0\,
      I1 => data0(5),
      O => fade_timer_0(5)
    );
\fade_timer[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \fade_timer[17]_i_3_n_0\,
      I1 => data0(6),
      O => fade_timer_0(6)
    );
\fade_timer[7]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \fade_timer[17]_i_3_n_0\,
      I1 => data0(7),
      O => fade_timer_0(7)
    );
\fade_timer[8]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \fade_timer[17]_i_3_n_0\,
      I1 => data0(8),
      O => fade_timer_0(8)
    );
\fade_timer[9]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \fade_timer[17]_i_3_n_0\,
      I1 => data0(9),
      O => fade_timer_0(9)
    );
\fade_timer_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \fade_timer[17]_i_2_n_0\,
      D => fade_timer_0(0),
      Q => fade_timer(0)
    );
\fade_timer_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \fade_timer[17]_i_2_n_0\,
      D => fade_timer_0(10),
      Q => fade_timer(10)
    );
\fade_timer_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \fade_timer[17]_i_2_n_0\,
      D => fade_timer_0(11),
      Q => fade_timer(11)
    );
\fade_timer_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \fade_timer[17]_i_2_n_0\,
      D => fade_timer_0(12),
      Q => fade_timer(12)
    );
\fade_timer_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \fade_timer[17]_i_2_n_0\,
      D => fade_timer_0(13),
      Q => fade_timer(13)
    );
\fade_timer_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \fade_timer[17]_i_2_n_0\,
      D => fade_timer_0(14),
      Q => fade_timer(14)
    );
\fade_timer_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \fade_timer[17]_i_2_n_0\,
      D => fade_timer_0(15),
      Q => fade_timer(15)
    );
\fade_timer_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \fade_timer[17]_i_2_n_0\,
      D => fade_timer_0(16),
      Q => fade_timer(16)
    );
\fade_timer_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \fade_timer[17]_i_2_n_0\,
      D => fade_timer_0(17),
      Q => fade_timer(17)
    );
\fade_timer_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \fade_timer[17]_i_2_n_0\,
      D => fade_timer_0(1),
      Q => fade_timer(1)
    );
\fade_timer_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \fade_timer[17]_i_2_n_0\,
      D => fade_timer_0(2),
      Q => fade_timer(2)
    );
\fade_timer_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \fade_timer[17]_i_2_n_0\,
      D => fade_timer_0(3),
      Q => fade_timer(3)
    );
\fade_timer_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \fade_timer[17]_i_2_n_0\,
      D => fade_timer_0(4),
      Q => fade_timer(4)
    );
\fade_timer_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \fade_timer[17]_i_2_n_0\,
      D => fade_timer_0(5),
      Q => fade_timer(5)
    );
\fade_timer_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \fade_timer[17]_i_2_n_0\,
      D => fade_timer_0(6),
      Q => fade_timer(6)
    );
\fade_timer_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \fade_timer[17]_i_2_n_0\,
      D => fade_timer_0(7),
      Q => fade_timer(7)
    );
\fade_timer_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \fade_timer[17]_i_2_n_0\,
      D => fade_timer_0(8),
      Q => fade_timer(8)
    );
\fade_timer_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \fade_timer[17]_i_2_n_0\,
      D => fade_timer_0(9),
      Q => fade_timer(9)
    );
\i__carry_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000000627064E"
    )
        port map (
      I0 => \blend_reg_n_0_[7]\,
      I1 => \segment_reg_n_0_[0]\,
      I2 => value_g_reg(7),
      I3 => value_g_reg(6),
      I4 => \blend_reg_n_0_[6]\,
      I5 => \segment_reg_n_0_[1]\,
      O => \i__carry_i_1_n_0\
    );
\i__carry_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000098D091B"
    )
        port map (
      I0 => \blend_reg_n_0_[7]\,
      I1 => \segment_reg_n_0_[1]\,
      I2 => value_r_reg(7),
      I3 => value_r_reg(6),
      I4 => \blend_reg_n_0_[6]\,
      I5 => \segment_reg_n_0_[0]\,
      O => \i__carry_i_1__0_n_0\
    );
\i__carry_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000000627064E"
    )
        port map (
      I0 => \blend_reg_n_0_[5]\,
      I1 => \segment_reg_n_0_[0]\,
      I2 => value_g_reg(5),
      I3 => value_g_reg(4),
      I4 => \blend_reg_n_0_[4]\,
      I5 => \segment_reg_n_0_[1]\,
      O => \i__carry_i_2_n_0\
    );
\i__carry_i_2__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000098D091B"
    )
        port map (
      I0 => \blend_reg_n_0_[5]\,
      I1 => \segment_reg_n_0_[1]\,
      I2 => value_r_reg(5),
      I3 => value_r_reg(4),
      I4 => \blend_reg_n_0_[4]\,
      I5 => \segment_reg_n_0_[0]\,
      O => \i__carry_i_2__0_n_0\
    );
\i__carry_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000000627064E"
    )
        port map (
      I0 => \blend_reg_n_0_[3]\,
      I1 => \segment_reg_n_0_[0]\,
      I2 => value_g_reg(3),
      I3 => value_g_reg(2),
      I4 => \blend_reg_n_0_[2]\,
      I5 => \segment_reg_n_0_[1]\,
      O => \i__carry_i_3_n_0\
    );
\i__carry_i_3__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000098D091B"
    )
        port map (
      I0 => \blend_reg_n_0_[3]\,
      I1 => \segment_reg_n_0_[1]\,
      I2 => value_r_reg(3),
      I3 => value_r_reg(2),
      I4 => \blend_reg_n_0_[2]\,
      I5 => \segment_reg_n_0_[0]\,
      O => \i__carry_i_3__0_n_0\
    );
\i__carry_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000021000001FF2"
    )
        port map (
      I0 => \blend_reg_n_0_[0]\,
      I1 => value_g_reg(0),
      I2 => \segment_reg_n_0_[0]\,
      I3 => \blend_reg_n_0_[1]\,
      I4 => \segment_reg_n_0_[1]\,
      I5 => value_g_reg(1),
      O => \i__carry_i_4_n_0\
    );
\i__carry_i_4__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000020010000F12F"
    )
        port map (
      I0 => \blend_reg_n_0_[0]\,
      I1 => value_r_reg(0),
      I2 => \segment_reg_n_0_[1]\,
      I3 => \blend_reg_n_0_[1]\,
      I4 => \segment_reg_n_0_[0]\,
      I5 => value_r_reg(1),
      O => \i__carry_i_4__0_n_0\
    );
\i__carry_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"001E210C120C002D"
    )
        port map (
      I0 => \blend_reg_n_0_[6]\,
      I1 => \segment_reg_n_0_[1]\,
      I2 => value_g_reg(6),
      I3 => value_g_reg(7),
      I4 => \segment_reg_n_0_[0]\,
      I5 => \blend_reg_n_0_[7]\,
      O => \i__carry_i_5_n_0\
    );
\i__carry_i_5__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"210C001E002D120C"
    )
        port map (
      I0 => \blend_reg_n_0_[6]\,
      I1 => \segment_reg_n_0_[0]\,
      I2 => value_r_reg(6),
      I3 => value_r_reg(7),
      I4 => \segment_reg_n_0_[1]\,
      I5 => \blend_reg_n_0_[7]\,
      O => \i__carry_i_5__0_n_0\
    );
\i__carry_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"001E210C120C002D"
    )
        port map (
      I0 => \blend_reg_n_0_[4]\,
      I1 => \segment_reg_n_0_[1]\,
      I2 => value_g_reg(4),
      I3 => value_g_reg(5),
      I4 => \segment_reg_n_0_[0]\,
      I5 => \blend_reg_n_0_[5]\,
      O => \i__carry_i_6_n_0\
    );
\i__carry_i_6__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"210C001E002D120C"
    )
        port map (
      I0 => \blend_reg_n_0_[4]\,
      I1 => \segment_reg_n_0_[0]\,
      I2 => value_r_reg(4),
      I3 => value_r_reg(5),
      I4 => \segment_reg_n_0_[1]\,
      I5 => \blend_reg_n_0_[5]\,
      O => \i__carry_i_6__0_n_0\
    );
\i__carry_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1112118411481121"
    )
        port map (
      I0 => value_g_reg(2),
      I1 => value_g_reg(3),
      I2 => \blend_reg_n_0_[2]\,
      I3 => \segment_reg_n_0_[1]\,
      I4 => \segment_reg_n_0_[0]\,
      I5 => \blend_reg_n_0_[3]\,
      O => \i__carry_i_7_n_0\
    );
\i__carry_i_7__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1184111211211148"
    )
        port map (
      I0 => value_r_reg(2),
      I1 => value_r_reg(3),
      I2 => \blend_reg_n_0_[2]\,
      I3 => \segment_reg_n_0_[0]\,
      I4 => \segment_reg_n_0_[1]\,
      I5 => \blend_reg_n_0_[3]\,
      O => \i__carry_i_7__0_n_0\
    );
\i__carry_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0306039003600309"
    )
        port map (
      I0 => \blend_reg_n_0_[1]\,
      I1 => value_g_reg(1),
      I2 => value_g_reg(0),
      I3 => \segment_reg_n_0_[1]\,
      I4 => \segment_reg_n_0_[0]\,
      I5 => \blend_reg_n_0_[0]\,
      O => \i__carry_i_8_n_0\
    );
\i__carry_i_8__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0390030603090360"
    )
        port map (
      I0 => \blend_reg_n_0_[1]\,
      I1 => value_r_reg(1),
      I2 => value_r_reg(0),
      I3 => \segment_reg_n_0_[0]\,
      I4 => \segment_reg_n_0_[1]\,
      I5 => \blend_reg_n_0_[0]\,
      O => \i__carry_i_8__0_n_0\
    );
rgb_led2_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => rgb_led2,
      CO(2) => rgb_led2_carry_n_1,
      CO(1) => rgb_led2_carry_n_2,
      CO(0) => rgb_led2_carry_n_3,
      CYINIT => '0',
      DI(3) => rgb_led2_carry_i_1_n_0,
      DI(2) => rgb_led2_carry_i_2_n_0,
      DI(1) => rgb_led2_carry_i_3_n_0,
      DI(0) => rgb_led2_carry_i_4_n_0,
      O(3 downto 0) => NLW_rgb_led2_carry_O_UNCONNECTED(3 downto 0),
      S(3) => rgb_led2_carry_i_5_n_0,
      S(2) => rgb_led2_carry_i_6_n_0,
      S(1) => rgb_led2_carry_i_7_n_0,
      S(0) => rgb_led2_carry_i_8_n_0
    );
rgb_led2_carry_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0700031001300070"
    )
        port map (
      I0 => value_b_reg(6),
      I1 => value_b_reg(7),
      I2 => \segment_reg_n_0_[1]\,
      I3 => \segment_reg_n_0_[0]\,
      I4 => \blend_reg_n_0_[6]\,
      I5 => \blend_reg_n_0_[7]\,
      O => rgb_led2_carry_i_1_n_0
    );
rgb_led2_carry_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0700031001300070"
    )
        port map (
      I0 => value_b_reg(4),
      I1 => value_b_reg(5),
      I2 => \segment_reg_n_0_[1]\,
      I3 => \segment_reg_n_0_[0]\,
      I4 => \blend_reg_n_0_[4]\,
      I5 => \blend_reg_n_0_[5]\,
      O => rgb_led2_carry_i_2_n_0
    );
rgb_led2_carry_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0700031001300070"
    )
        port map (
      I0 => value_b_reg(2),
      I1 => value_b_reg(3),
      I2 => \segment_reg_n_0_[1]\,
      I3 => \segment_reg_n_0_[0]\,
      I4 => \blend_reg_n_0_[2]\,
      I5 => \blend_reg_n_0_[3]\,
      O => rgb_led2_carry_i_3_n_0
    );
rgb_led2_carry_i_4: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0700031001300070"
    )
        port map (
      I0 => value_b_reg(0),
      I1 => value_b_reg(1),
      I2 => \segment_reg_n_0_[1]\,
      I3 => \segment_reg_n_0_[0]\,
      I4 => \blend_reg_n_0_[0]\,
      I5 => \blend_reg_n_0_[1]\,
      O => rgb_led2_carry_i_4_n_0
    );
rgb_led2_carry_i_5: unisim.vcomponents.LUT6
    generic map(
      INIT => X"018004200240F81F"
    )
        port map (
      I0 => \blend_reg_n_0_[7]\,
      I1 => \blend_reg_n_0_[6]\,
      I2 => \segment_reg_n_0_[0]\,
      I3 => \segment_reg_n_0_[1]\,
      I4 => value_b_reg(6),
      I5 => value_b_reg(7),
      O => rgb_led2_carry_i_5_n_0
    );
rgb_led2_carry_i_6: unisim.vcomponents.LUT6
    generic map(
      INIT => X"018004200240F81F"
    )
        port map (
      I0 => \blend_reg_n_0_[5]\,
      I1 => \blend_reg_n_0_[4]\,
      I2 => \segment_reg_n_0_[0]\,
      I3 => \segment_reg_n_0_[1]\,
      I4 => value_b_reg(4),
      I5 => value_b_reg(5),
      O => rgb_led2_carry_i_6_n_0
    );
rgb_led2_carry_i_7: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1811124114211181"
    )
        port map (
      I0 => value_b_reg(3),
      I1 => value_b_reg(2),
      I2 => \segment_reg_n_0_[1]\,
      I3 => \segment_reg_n_0_[0]\,
      I4 => \blend_reg_n_0_[2]\,
      I5 => \blend_reg_n_0_[3]\,
      O => rgb_led2_carry_i_7_n_0
    );
rgb_led2_carry_i_8: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1811124114211181"
    )
        port map (
      I0 => value_b_reg(1),
      I1 => value_b_reg(0),
      I2 => \segment_reg_n_0_[1]\,
      I3 => \segment_reg_n_0_[0]\,
      I4 => \blend_reg_n_0_[0]\,
      I5 => \blend_reg_n_0_[1]\,
      O => rgb_led2_carry_i_8_n_0
    );
\rgb_led2_inferred__0/i__carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => rgb_led21_in,
      CO(2) => \rgb_led2_inferred__0/i__carry_n_1\,
      CO(1) => \rgb_led2_inferred__0/i__carry_n_2\,
      CO(0) => \rgb_led2_inferred__0/i__carry_n_3\,
      CYINIT => '0',
      DI(3) => \i__carry_i_1_n_0\,
      DI(2) => \i__carry_i_2_n_0\,
      DI(1) => \i__carry_i_3_n_0\,
      DI(0) => \i__carry_i_4_n_0\,
      O(3 downto 0) => \NLW_rgb_led2_inferred__0/i__carry_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry_i_5_n_0\,
      S(2) => \i__carry_i_6_n_0\,
      S(1) => \i__carry_i_7_n_0\,
      S(0) => \i__carry_i_8_n_0\
    );
\rgb_led2_inferred__1/i__carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => rgb_led24_in,
      CO(2) => \rgb_led2_inferred__1/i__carry_n_1\,
      CO(1) => \rgb_led2_inferred__1/i__carry_n_2\,
      CO(0) => \rgb_led2_inferred__1/i__carry_n_3\,
      CYINIT => '0',
      DI(3) => \i__carry_i_1__0_n_0\,
      DI(2) => \i__carry_i_2__0_n_0\,
      DI(1) => \i__carry_i_3__0_n_0\,
      DI(0) => \i__carry_i_4__0_n_0\,
      O(3 downto 0) => \NLW_rgb_led2_inferred__1/i__carry_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry_i_5__0_n_0\,
      S(2) => \i__carry_i_6__0_n_0\,
      S(1) => \i__carry_i_7__0_n_0\,
      S(0) => \i__carry_i_8__0_n_0\
    );
\rgb_led[0]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFF10FF00FF00"
    )
        port map (
      I0 => \rgb_led[0]_INST_0_i_1_n_0\,
      I1 => \segment_reg_n_0_[1]\,
      I2 => \segment_reg_n_0_[0]\,
      I3 => \rgb_led[0]_INST_0_i_2_n_0\,
      I4 => rgb_led2,
      I5 => reset_n,
      O => rgb_led(0)
    );
\rgb_led[0]_INST_0_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BF"
    )
        port map (
      I0 => \rgb_led[0]_INST_0_i_3_n_0\,
      I1 => \blend_reg_n_0_[7]\,
      I2 => \blend_reg_n_0_[6]\,
      O => \rgb_led[0]_INST_0_i_1_n_0\
    );
\rgb_led[0]_INST_0_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0004000000000000"
    )
        port map (
      I0 => \segment_reg_n_0_[0]\,
      I1 => \segment_reg_n_0_[1]\,
      I2 => \blend_reg_n_0_[1]\,
      I3 => \blend_reg_n_0_[0]\,
      I4 => reset_n,
      I5 => \rgb_led[0]_INST_0_i_4_n_0\,
      O => \rgb_led[0]_INST_0_i_2_n_0\
    );
\rgb_led[0]_INST_0_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFFFFFFFFFF"
    )
        port map (
      I0 => \blend_reg_n_0_[0]\,
      I1 => \blend_reg_n_0_[1]\,
      I2 => \blend_reg_n_0_[2]\,
      I3 => \blend_reg_n_0_[3]\,
      I4 => \blend_reg_n_0_[5]\,
      I5 => \blend_reg_n_0_[4]\,
      O => \rgb_led[0]_INST_0_i_3_n_0\
    );
\rgb_led[0]_INST_0_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000001"
    )
        port map (
      I0 => \blend_reg_n_0_[4]\,
      I1 => \blend_reg_n_0_[5]\,
      I2 => \blend_reg_n_0_[2]\,
      I3 => \blend_reg_n_0_[3]\,
      I4 => \blend_reg_n_0_[7]\,
      I5 => \blend_reg_n_0_[6]\,
      O => \rgb_led[0]_INST_0_i_4_n_0\
    );
\rgb_led[1]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AEEA0000AAAA0000"
    )
        port map (
      I0 => rgb_led21_in,
      I1 => \rgb_led[1]_INST_0_i_1_n_0\,
      I2 => \segment_reg_n_0_[0]\,
      I3 => \blend_reg_n_0_[1]\,
      I4 => reset_n,
      I5 => \rgb_led[1]_INST_0_i_2_n_0\,
      O => rgb_led(1)
    );
\rgb_led[1]_INST_0_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2008"
    )
        port map (
      I0 => \rgb_led[1]_INST_0_i_3_n_0\,
      I1 => \segment_reg_n_0_[0]\,
      I2 => \blend_reg_n_0_[7]\,
      I3 => \blend_reg_n_0_[6]\,
      O => \rgb_led[1]_INST_0_i_1_n_0\
    );
\rgb_led[1]_INST_0_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"06"
    )
        port map (
      I0 => \blend_reg_n_0_[0]\,
      I1 => \segment_reg_n_0_[0]\,
      I2 => \segment_reg_n_0_[1]\,
      O => \rgb_led[1]_INST_0_i_2_n_0\
    );
\rgb_led[1]_INST_0_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"08000010"
    )
        port map (
      I0 => \blend_reg_n_0_[3]\,
      I1 => \blend_reg_n_0_[2]\,
      I2 => \segment_reg_n_0_[0]\,
      I3 => \blend_reg_n_0_[5]\,
      I4 => \blend_reg_n_0_[4]\,
      O => \rgb_led[1]_INST_0_i_3_n_0\
    );
\rgb_led[2]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EAAE0000AAAA0000"
    )
        port map (
      I0 => rgb_led24_in,
      I1 => \rgb_led[2]_INST_0_i_1_n_0\,
      I2 => \segment_reg_n_0_[1]\,
      I3 => \blend_reg_n_0_[1]\,
      I4 => reset_n,
      I5 => \rgb_led[2]_INST_0_i_2_n_0\,
      O => rgb_led(2)
    );
\rgb_led[2]_INST_0_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8002"
    )
        port map (
      I0 => \rgb_led[2]_INST_0_i_3_n_0\,
      I1 => \segment_reg_n_0_[1]\,
      I2 => \blend_reg_n_0_[7]\,
      I3 => \blend_reg_n_0_[6]\,
      O => \rgb_led[2]_INST_0_i_1_n_0\
    );
\rgb_led[2]_INST_0_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"09"
    )
        port map (
      I0 => \blend_reg_n_0_[0]\,
      I1 => \segment_reg_n_0_[1]\,
      I2 => \segment_reg_n_0_[0]\,
      O => \rgb_led[2]_INST_0_i_2_n_0\
    );
\rgb_led[2]_INST_0_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000001"
    )
        port map (
      I0 => \blend_reg_n_0_[3]\,
      I1 => \blend_reg_n_0_[2]\,
      I2 => \segment_reg_n_0_[1]\,
      I3 => \blend_reg_n_0_[5]\,
      I4 => \blend_reg_n_0_[4]\,
      O => \rgb_led[2]_INST_0_i_3_n_0\
    );
\segment[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FC01"
    )
        port map (
      I0 => \segment_reg_n_0_[1]\,
      I1 => \rgb_led[0]_INST_0_i_1_n_0\,
      I2 => \fade_timer[17]_i_3_n_0\,
      I3 => \segment_reg_n_0_[0]\,
      O => \segment[0]_i_1_n_0\
    );
\segment[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FC02"
    )
        port map (
      I0 => \segment_reg_n_0_[0]\,
      I1 => \rgb_led[0]_INST_0_i_1_n_0\,
      I2 => \fade_timer[17]_i_3_n_0\,
      I3 => \segment_reg_n_0_[1]\,
      O => \segment[1]_i_1_n_0\
    );
\segment_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \fade_timer[17]_i_2_n_0\,
      D => \segment[0]_i_1_n_0\,
      Q => \segment_reg_n_0_[0]\
    );
\segment_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \fade_timer[17]_i_2_n_0\,
      D => \segment[1]_i_1_n_0\,
      Q => \segment_reg_n_0_[1]\
    );
\value_b[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => value_b_reg(0),
      O => \value_b[0]_i_1_n_0\
    );
\value_b[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => value_b_reg(0),
      I1 => value_b_reg(1),
      O => p_0_in(1)
    );
\value_b[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => value_b_reg(1),
      I1 => value_b_reg(0),
      I2 => value_b_reg(2),
      O => p_0_in(2)
    );
\value_b[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => value_b_reg(2),
      I1 => value_b_reg(0),
      I2 => value_b_reg(1),
      I3 => value_b_reg(3),
      O => p_0_in(3)
    );
\value_b[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF8000"
    )
        port map (
      I0 => value_b_reg(0),
      I1 => value_b_reg(1),
      I2 => value_b_reg(2),
      I3 => value_b_reg(3),
      I4 => value_b_reg(4),
      O => p_0_in(4)
    );
\value_b[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFF80000000"
    )
        port map (
      I0 => value_b_reg(4),
      I1 => value_b_reg(3),
      I2 => value_b_reg(2),
      I3 => value_b_reg(1),
      I4 => value_b_reg(0),
      I5 => value_b_reg(5),
      O => p_0_in(5)
    );
\value_b[6]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => \value_b[7]_i_2_n_0\,
      I1 => value_b_reg(4),
      I2 => value_b_reg(5),
      I3 => value_b_reg(6),
      O => p_0_in(6)
    );
\value_b[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF8000"
    )
        port map (
      I0 => \value_b[7]_i_2_n_0\,
      I1 => value_b_reg(6),
      I2 => value_b_reg(5),
      I3 => value_b_reg(4),
      I4 => value_b_reg(7),
      O => p_0_in(7)
    );
\value_b[7]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => value_b_reg(3),
      I1 => value_b_reg(2),
      I2 => value_b_reg(1),
      I3 => value_b_reg(0),
      O => \value_b[7]_i_2_n_0\
    );
\value_b_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \fade_timer[17]_i_2_n_0\,
      D => \value_b[0]_i_1_n_0\,
      Q => value_b_reg(0)
    );
\value_b_reg[1]\: unisim.vcomponents.FDPE
     port map (
      C => clk,
      CE => '1',
      D => p_0_in(1),
      PRE => \fade_timer[17]_i_2_n_0\,
      Q => value_b_reg(1)
    );
\value_b_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \fade_timer[17]_i_2_n_0\,
      D => p_0_in(2),
      Q => value_b_reg(2)
    );
\value_b_reg[3]\: unisim.vcomponents.FDPE
     port map (
      C => clk,
      CE => '1',
      D => p_0_in(3),
      PRE => \fade_timer[17]_i_2_n_0\,
      Q => value_b_reg(3)
    );
\value_b_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \fade_timer[17]_i_2_n_0\,
      D => p_0_in(4),
      Q => value_b_reg(4)
    );
\value_b_reg[5]\: unisim.vcomponents.FDPE
     port map (
      C => clk,
      CE => '1',
      D => p_0_in(5),
      PRE => \fade_timer[17]_i_2_n_0\,
      Q => value_b_reg(5)
    );
\value_b_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \fade_timer[17]_i_2_n_0\,
      D => p_0_in(6),
      Q => value_b_reg(6)
    );
\value_b_reg[7]\: unisim.vcomponents.FDPE
     port map (
      C => clk,
      CE => '1',
      D => p_0_in(7),
      PRE => \fade_timer[17]_i_2_n_0\,
      Q => value_b_reg(7)
    );
\value_g[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => value_g_reg(0),
      O => \value_g[0]_i_1_n_0\
    );
\value_g[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => value_g_reg(0),
      I1 => value_g_reg(1),
      O => \p_0_in__0\(1)
    );
\value_g[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => value_g_reg(1),
      I1 => value_g_reg(0),
      I2 => value_g_reg(2),
      O => \p_0_in__0\(2)
    );
\value_g[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => value_g_reg(2),
      I1 => value_g_reg(0),
      I2 => value_g_reg(1),
      I3 => value_g_reg(3),
      O => \p_0_in__0\(3)
    );
\value_g[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF8000"
    )
        port map (
      I0 => value_g_reg(0),
      I1 => value_g_reg(1),
      I2 => value_g_reg(2),
      I3 => value_g_reg(3),
      I4 => value_g_reg(4),
      O => \p_0_in__0\(4)
    );
\value_g[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFF80000000"
    )
        port map (
      I0 => value_g_reg(4),
      I1 => value_g_reg(3),
      I2 => value_g_reg(2),
      I3 => value_g_reg(1),
      I4 => value_g_reg(0),
      I5 => value_g_reg(5),
      O => \p_0_in__0\(5)
    );
\value_g[6]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => \value_g[7]_i_2_n_0\,
      I1 => value_g_reg(4),
      I2 => value_g_reg(5),
      I3 => value_g_reg(6),
      O => \p_0_in__0\(6)
    );
\value_g[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF8000"
    )
        port map (
      I0 => \value_g[7]_i_2_n_0\,
      I1 => value_g_reg(6),
      I2 => value_g_reg(5),
      I3 => value_g_reg(4),
      I4 => value_g_reg(7),
      O => \p_0_in__0\(7)
    );
\value_g[7]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => value_g_reg(3),
      I1 => value_g_reg(2),
      I2 => value_g_reg(1),
      I3 => value_g_reg(0),
      O => \value_g[7]_i_2_n_0\
    );
\value_g_reg[0]\: unisim.vcomponents.FDPE
     port map (
      C => clk,
      CE => '1',
      D => \value_g[0]_i_1_n_0\,
      PRE => \fade_timer[17]_i_2_n_0\,
      Q => value_g_reg(0)
    );
\value_g_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \fade_timer[17]_i_2_n_0\,
      D => \p_0_in__0\(1),
      Q => value_g_reg(1)
    );
\value_g_reg[2]\: unisim.vcomponents.FDPE
     port map (
      C => clk,
      CE => '1',
      D => \p_0_in__0\(2),
      PRE => \fade_timer[17]_i_2_n_0\,
      Q => value_g_reg(2)
    );
\value_g_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \fade_timer[17]_i_2_n_0\,
      D => \p_0_in__0\(3),
      Q => value_g_reg(3)
    );
\value_g_reg[4]\: unisim.vcomponents.FDPE
     port map (
      C => clk,
      CE => '1',
      D => \p_0_in__0\(4),
      PRE => \fade_timer[17]_i_2_n_0\,
      Q => value_g_reg(4)
    );
\value_g_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \fade_timer[17]_i_2_n_0\,
      D => \p_0_in__0\(5),
      Q => value_g_reg(5)
    );
\value_g_reg[6]\: unisim.vcomponents.FDPE
     port map (
      C => clk,
      CE => '1',
      D => \p_0_in__0\(6),
      PRE => \fade_timer[17]_i_2_n_0\,
      Q => value_g_reg(6)
    );
\value_g_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \fade_timer[17]_i_2_n_0\,
      D => \p_0_in__0\(7),
      Q => value_g_reg(7)
    );
\value_r[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => value_r_reg(0),
      O => \value_r[0]_i_1_n_0\
    );
\value_r[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => value_r_reg(0),
      I1 => value_r_reg(1),
      O => \p_0_in__1\(1)
    );
\value_r[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => value_r_reg(1),
      I1 => value_r_reg(0),
      I2 => value_r_reg(2),
      O => \p_0_in__1\(2)
    );
\value_r[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => value_r_reg(2),
      I1 => value_r_reg(0),
      I2 => value_r_reg(1),
      I3 => value_r_reg(3),
      O => \p_0_in__1\(3)
    );
\value_r[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF8000"
    )
        port map (
      I0 => value_r_reg(0),
      I1 => value_r_reg(1),
      I2 => value_r_reg(2),
      I3 => value_r_reg(3),
      I4 => value_r_reg(4),
      O => \p_0_in__1\(4)
    );
\value_r[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFF80000000"
    )
        port map (
      I0 => value_r_reg(4),
      I1 => value_r_reg(3),
      I2 => value_r_reg(2),
      I3 => value_r_reg(1),
      I4 => value_r_reg(0),
      I5 => value_r_reg(5),
      O => \p_0_in__1\(5)
    );
\value_r[6]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => \value_r[7]_i_2_n_0\,
      I1 => value_r_reg(4),
      I2 => value_r_reg(5),
      I3 => value_r_reg(6),
      O => \p_0_in__1\(6)
    );
\value_r[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF8000"
    )
        port map (
      I0 => \value_r[7]_i_2_n_0\,
      I1 => value_r_reg(6),
      I2 => value_r_reg(5),
      I3 => value_r_reg(4),
      I4 => value_r_reg(7),
      O => \p_0_in__1\(7)
    );
\value_r[7]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => value_r_reg(3),
      I1 => value_r_reg(2),
      I2 => value_r_reg(1),
      I3 => value_r_reg(0),
      O => \value_r[7]_i_2_n_0\
    );
\value_r_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \fade_timer[17]_i_2_n_0\,
      D => \value_r[0]_i_1_n_0\,
      Q => value_r_reg(0)
    );
\value_r_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \fade_timer[17]_i_2_n_0\,
      D => \p_0_in__1\(1),
      Q => value_r_reg(1)
    );
\value_r_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \fade_timer[17]_i_2_n_0\,
      D => \p_0_in__1\(2),
      Q => value_r_reg(2)
    );
\value_r_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \fade_timer[17]_i_2_n_0\,
      D => \p_0_in__1\(3),
      Q => value_r_reg(3)
    );
\value_r_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \fade_timer[17]_i_2_n_0\,
      D => \p_0_in__1\(4),
      Q => value_r_reg(4)
    );
\value_r_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \fade_timer[17]_i_2_n_0\,
      D => \p_0_in__1\(5),
      Q => value_r_reg(5)
    );
\value_r_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \fade_timer[17]_i_2_n_0\,
      D => \p_0_in__1\(6),
      Q => value_r_reg(6)
    );
\value_r_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \fade_timer[17]_i_2_n_0\,
      D => \p_0_in__1\(7),
      Q => value_r_reg(7)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_rgb_0_0 is
  port (
    clk : in STD_LOGIC;
    reset_n : in STD_LOGIC;
    rgb_led : out STD_LOGIC_VECTOR ( 2 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_rgb_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_rgb_0_0 : entity is "design_1_rgb_0_0,rgb,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of design_1_rgb_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of design_1_rgb_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of design_1_rgb_0_0 : entity is "rgb,Vivado 2025.2";
end design_1_rgb_0_0;

architecture STRUCTURE of design_1_rgb_0_0 is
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
inst: entity work.design_1_rgb_0_0_rgb
     port map (
      clk => clk,
      reset_n => reset_n,
      rgb_led(2 downto 0) => rgb_led(2 downto 0)
    );
end STRUCTURE;
