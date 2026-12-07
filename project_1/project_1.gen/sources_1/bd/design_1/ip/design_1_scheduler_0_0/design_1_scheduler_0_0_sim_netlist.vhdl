-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
-- Date        : Sun Dec  6 21:34:12 2026
-- Host        : fedora running 64-bit Fedora Linux 44 (Workstation Edition)
-- Command     : write_vhdl -force -mode funcsim
--               /home/alexolaru131/project_1/project_1.gen/sources_1/bd/design_1/ip/design_1_scheduler_0_0/design_1_scheduler_0_0_sim_netlist.vhdl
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
    worker_select : out STD_LOGIC_VECTOR ( 0 to 0 );
    worker_ready : in STD_LOGIC_VECTOR ( 2 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_scheduler_0_0_scheduler : entity is "scheduler";
end design_1_scheduler_0_0_scheduler;

architecture STRUCTURE of design_1_scheduler_0_0_scheduler is
begin
\worker_select__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"02"
    )
        port map (
      I0 => worker_ready(2),
      I1 => worker_ready(0),
      I2 => worker_ready(1),
      O => worker_select(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_scheduler_0_0 is
  port (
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
  signal \^worker_ready\ : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal \^worker_select\ : STD_LOGIC_VECTOR ( 2 downto 1 );
begin
  \^worker_ready\(2 downto 0) <= worker_ready(2 downto 0);
  worker_select(2 downto 1) <= \^worker_select\(2 downto 1);
  worker_select(0) <= \^worker_ready\(0);
inst: entity work.design_1_scheduler_0_0_scheduler
     port map (
      worker_ready(2 downto 0) => \^worker_ready\(2 downto 0),
      worker_select(0) => \^worker_select\(2)
    );
\worker_select[1]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^worker_ready\(1),
      I1 => \^worker_ready\(0),
      O => \^worker_select\(1)
    );
end STRUCTURE;
