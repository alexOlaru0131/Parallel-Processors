transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib riviera/xilinx_vip
vlib riviera/xpm
vlib riviera/axi_infrastructure_v1_1_0
vlib riviera/axi_vip_v1_1_22
vlib riviera/processing_system7_vip_v1_0_24
vlib riviera/xil_defaultlib
vlib riviera/axi_datamover_v5_1_37
vlib riviera/axi_sg_v4_1_21
vlib riviera/axi_dma_v7_1_37
vlib riviera/proc_sys_reset_v5_0_17
vlib riviera/smartconnect_v1_0
vlib riviera/axi_register_slice_v2_1_36
vlib riviera/axis_infrastructure_v1_1_1
vlib riviera/axis_register_slice_v1_1_35
vlib riviera/axis_switch_v1_1_35
vlib riviera/axis_data_fifo_v2_0_17
vlib riviera/xlslice_v1_0_5
vlib riviera/xlconcat_v2_1_7

vmap xilinx_vip riviera/xilinx_vip
vmap xpm riviera/xpm
vmap axi_infrastructure_v1_1_0 riviera/axi_infrastructure_v1_1_0
vmap axi_vip_v1_1_22 riviera/axi_vip_v1_1_22
vmap processing_system7_vip_v1_0_24 riviera/processing_system7_vip_v1_0_24
vmap xil_defaultlib riviera/xil_defaultlib
vmap axi_datamover_v5_1_37 riviera/axi_datamover_v5_1_37
vmap axi_sg_v4_1_21 riviera/axi_sg_v4_1_21
vmap axi_dma_v7_1_37 riviera/axi_dma_v7_1_37
vmap proc_sys_reset_v5_0_17 riviera/proc_sys_reset_v5_0_17
vmap smartconnect_v1_0 riviera/smartconnect_v1_0
vmap axi_register_slice_v2_1_36 riviera/axi_register_slice_v2_1_36
vmap axis_infrastructure_v1_1_1 riviera/axis_infrastructure_v1_1_1
vmap axis_register_slice_v1_1_35 riviera/axis_register_slice_v1_1_35
vmap axis_switch_v1_1_35 riviera/axis_switch_v1_1_35
vmap axis_data_fifo_v2_0_17 riviera/axis_data_fifo_v2_0_17
vmap xlslice_v1_0_5 riviera/xlslice_v1_0_5
vmap xlconcat_v2_1_7 riviera/xlconcat_v2_1_7

vlog -work xilinx_vip  -incr "+incdir+/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_22 -l processing_system7_vip_v1_0_24 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_36 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_switch_v1_1_35 -l axis_data_fifo_v2_0_17 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/hdl/axi_vip_if.sv" \
"/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/hdl/clk_vip_if.sv" \
"/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work xpm  -incr "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_22 -l processing_system7_vip_v1_0_24 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_36 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_switch_v1_1_35 -l axis_data_fifo_v2_0_17 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"/home/alexolaru131/Xilinx/2025.2/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"/home/alexolaru131/Xilinx/2025.2/data/ip/xpm/xpm_fifo/hdl/xpm_fifo.sv" \
"/home/alexolaru131/Xilinx/2025.2/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -93  -incr \
"/home/alexolaru131/Xilinx/2025.2/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work axi_infrastructure_v1_1_0  -incr -v2k5 "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_22 -l processing_system7_vip_v1_0_24 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_36 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_switch_v1_1_35 -l axis_data_fifo_v2_0_17 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../../fpga.gen/sources_1/bd/design_1/ipshared/ec67/hdl/axi_infrastructure_v1_1_vl_rfs.v" \

vlog -work axi_vip_v1_1_22  -incr "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_22 -l processing_system7_vip_v1_0_24 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_36 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_switch_v1_1_35 -l axis_data_fifo_v2_0_17 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../../fpga.gen/sources_1/bd/design_1/ipshared/b16a/hdl/axi_vip_v1_1_vl_rfs.sv" \

vlog -work processing_system7_vip_v1_0_24  -incr "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_22 -l processing_system7_vip_v1_0_24 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_36 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_switch_v1_1_35 -l axis_data_fifo_v2_0_17 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../../fpga.gen/sources_1/bd/design_1/ipshared/9a25/hdl/processing_system7_vip_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_22 -l processing_system7_vip_v1_0_24 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_36 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_switch_v1_1_35 -l axis_data_fifo_v2_0_17 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../bd/design_1/ip/design_1_processing_system7_0_0/sim/design_1_processing_system7_0_0.v" \

vcom -work axi_datamover_v5_1_37 -93  -incr \
"../../../../fpga.gen/sources_1/bd/design_1/ipshared/d44a/hdl/axi_datamover_v5_1_vh_rfs.vhd" \

vcom -work axi_sg_v4_1_21 -93  -incr \
"../../../../fpga.gen/sources_1/bd/design_1/ipshared/b193/hdl/axi_sg_v4_1_rfs.vhd" \

vcom -work axi_dma_v7_1_37 -93  -incr \
"../../../../fpga.gen/sources_1/bd/design_1/ipshared/7f6a/hdl/axi_dma_v7_1_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/design_1/ip/design_1_axi_dma_0_0/sim/design_1_axi_dma_0_0.vhd" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_22 -l processing_system7_vip_v1_0_24 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_36 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_switch_v1_1_35 -l axis_data_fifo_v2_0_17 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/sim/bd_afc3.v" \

vcom -work proc_sys_reset_v5_0_17 -93  -incr \
"../../../../fpga.gen/sources_1/bd/design_1/ipshared/9438/hdl/proc_sys_reset_v5_0_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_1/sim/bd_afc3_psr_aclk_0.vhd" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_22 -l processing_system7_vip_v1_0_24 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_36 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_switch_v1_1_35 -l axis_data_fifo_v2_0_17 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../../fpga.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/sc_util_v1_0_vl_rfs.sv" \
"../../../../fpga.gen/sources_1/bd/design_1/ipshared/3d9a/hdl/sc_mmu_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_22 -l processing_system7_vip_v1_0_24 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_36 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_switch_v1_1_35 -l axis_data_fifo_v2_0_17 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_2/sim/bd_afc3_s00mmu_0.sv" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_22 -l processing_system7_vip_v1_0_24 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_36 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_switch_v1_1_35 -l axis_data_fifo_v2_0_17 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../../fpga.gen/sources_1/bd/design_1/ipshared/7785/hdl/sc_transaction_regulator_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_22 -l processing_system7_vip_v1_0_24 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_36 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_switch_v1_1_35 -l axis_data_fifo_v2_0_17 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_3/sim/bd_afc3_s00tr_0.sv" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_22 -l processing_system7_vip_v1_0_24 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_36 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_switch_v1_1_35 -l axis_data_fifo_v2_0_17 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../../fpga.gen/sources_1/bd/design_1/ipshared/3051/hdl/sc_si_converter_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_22 -l processing_system7_vip_v1_0_24 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_36 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_switch_v1_1_35 -l axis_data_fifo_v2_0_17 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_4/sim/bd_afc3_s00sic_0.sv" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_22 -l processing_system7_vip_v1_0_24 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_36 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_switch_v1_1_35 -l axis_data_fifo_v2_0_17 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../../fpga.gen/sources_1/bd/design_1/ipshared/852f/hdl/sc_axi2sc_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_22 -l processing_system7_vip_v1_0_24 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_36 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_switch_v1_1_35 -l axis_data_fifo_v2_0_17 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_5/sim/bd_afc3_s00a2s_0.sv" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_22 -l processing_system7_vip_v1_0_24 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_36 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_switch_v1_1_35 -l axis_data_fifo_v2_0_17 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../../fpga.gen/sources_1/bd/design_1/ipshared/00fe/hdl/sc_node_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_22 -l processing_system7_vip_v1_0_24 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_36 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_switch_v1_1_35 -l axis_data_fifo_v2_0_17 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_6/sim/bd_afc3_sarn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_7/sim/bd_afc3_srn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_8/sim/bd_afc3_sawn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_9/sim/bd_afc3_swn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_10/sim/bd_afc3_sbn_0.sv" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_22 -l processing_system7_vip_v1_0_24 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_36 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_switch_v1_1_35 -l axis_data_fifo_v2_0_17 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../../fpga.gen/sources_1/bd/design_1/ipshared/fca9/hdl/sc_sc2axi_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_22 -l processing_system7_vip_v1_0_24 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_36 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_switch_v1_1_35 -l axis_data_fifo_v2_0_17 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_11/sim/bd_afc3_m00s2a_0.sv" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_22 -l processing_system7_vip_v1_0_24 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_36 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_switch_v1_1_35 -l axis_data_fifo_v2_0_17 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../../fpga.gen/sources_1/bd/design_1/ipshared/e44a/hdl/sc_exit_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_22 -l processing_system7_vip_v1_0_24 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_36 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_switch_v1_1_35 -l axis_data_fifo_v2_0_17 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_12/sim/bd_afc3_m00e_0.sv" \

vcom -work smartconnect_v1_0 -93  -incr \
"../../../../fpga.gen/sources_1/bd/design_1/ipshared/cb42/hdl/sc_ultralite_v1_0_rfs.vhd" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_22 -l processing_system7_vip_v1_0_24 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_36 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_switch_v1_1_35 -l axis_data_fifo_v2_0_17 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../../fpga.gen/sources_1/bd/design_1/ipshared/cb42/hdl/sc_ultralite_v1_0_rfs.sv" \
"../../../../fpga.gen/sources_1/bd/design_1/ipshared/0848/hdl/sc_switchboard_v1_0_vl_rfs.sv" \

vlog -work axi_register_slice_v2_1_36  -incr -v2k5 "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_22 -l processing_system7_vip_v1_0_24 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_36 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_switch_v1_1_35 -l axis_data_fifo_v2_0_17 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../../fpga.gen/sources_1/bd/design_1/ipshared/bc4b/hdl/axi_register_slice_v2_1_vl_rfs.v" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_22 -l processing_system7_vip_v1_0_24 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_36 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_switch_v1_1_35 -l axis_data_fifo_v2_0_17 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../bd/design_1/ip/design_1_axi_smc_0/sim/design_1_axi_smc_0.sv" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_22 -l processing_system7_vip_v1_0_24 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_36 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_switch_v1_1_35 -l axis_data_fifo_v2_0_17 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/sim/bd_48ac.v" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_1/sim/bd_48ac_psr_aclk_0.vhd" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_22 -l processing_system7_vip_v1_0_24 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_36 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_switch_v1_1_35 -l axis_data_fifo_v2_0_17 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_2/sim/bd_48ac_arsw_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_3/sim/bd_48ac_rsw_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_4/sim/bd_48ac_awsw_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_5/sim/bd_48ac_wsw_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_6/sim/bd_48ac_bsw_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_7/sim/bd_48ac_s00mmu_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_8/sim/bd_48ac_s00tr_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_9/sim/bd_48ac_s00sic_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_10/sim/bd_48ac_s00a2s_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_11/sim/bd_48ac_sarn_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_12/sim/bd_48ac_srn_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_13/sim/bd_48ac_s01mmu_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_14/sim/bd_48ac_s01tr_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_15/sim/bd_48ac_s01sic_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_16/sim/bd_48ac_s01a2s_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_17/sim/bd_48ac_sawn_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_18/sim/bd_48ac_swn_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_19/sim/bd_48ac_sbn_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_20/sim/bd_48ac_m00s2a_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_21/sim/bd_48ac_m00arn_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_22/sim/bd_48ac_m00rn_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_23/sim/bd_48ac_m00awn_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_24/sim/bd_48ac_m00wn_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_25/sim/bd_48ac_m00bn_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_26/sim/bd_48ac_m00e_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/sim/design_1_smartconnect_0_0.sv" \

vlog -work axis_infrastructure_v1_1_1  -incr -v2k5 "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_22 -l processing_system7_vip_v1_0_24 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_36 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_switch_v1_1_35 -l axis_data_fifo_v2_0_17 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../../fpga.gen/sources_1/bd/design_1/ipshared/434f/hdl/axis_infrastructure_v1_1_vl_rfs.v" \

vlog -work axis_register_slice_v1_1_35  -incr -v2k5 "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_22 -l processing_system7_vip_v1_0_24 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_36 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_switch_v1_1_35 -l axis_data_fifo_v2_0_17 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../../fpga.gen/sources_1/bd/design_1/ipshared/be12/hdl/axis_register_slice_v1_1_vl_rfs.v" \

vlog -work axis_switch_v1_1_35  -incr -v2k5 "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_22 -l processing_system7_vip_v1_0_24 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_36 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_switch_v1_1_35 -l axis_data_fifo_v2_0_17 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../../fpga.gen/sources_1/bd/design_1/ipshared/4eea/hdl/axis_switch_v1_1_vl_rfs.v" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_22 -l processing_system7_vip_v1_0_24 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_36 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_switch_v1_1_35 -l axis_data_fifo_v2_0_17 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../bd/design_1/ip/design_1_axis_switch_0_0/sim/design_1_axis_switch_0_0.v" \

vlog -work axis_data_fifo_v2_0_17  -incr -v2k5 "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_22 -l processing_system7_vip_v1_0_24 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_36 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_switch_v1_1_35 -l axis_data_fifo_v2_0_17 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../../fpga.gen/sources_1/bd/design_1/ipshared/e1e3/hdl/axis_data_fifo_v2_0_vl_rfs.v" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_22 -l processing_system7_vip_v1_0_24 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_36 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_switch_v1_1_35 -l axis_data_fifo_v2_0_17 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../bd/design_1/ip/design_1_axis_data_fifo_0_0/sim/design_1_axis_data_fifo_0_0.v" \
"../../../bd/design_1/ip/design_1_spi_master_0_0/sim/design_1_spi_master_0_0.v" \

vlog -work xlslice_v1_0_5  -incr -v2k5 "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_22 -l processing_system7_vip_v1_0_24 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_36 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_switch_v1_1_35 -l axis_data_fifo_v2_0_17 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../../fpga.gen/sources_1/bd/design_1/ipshared/6792/hdl/xlslice_v1_0_vl_rfs.v" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_22 -l processing_system7_vip_v1_0_24 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_36 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_switch_v1_1_35 -l axis_data_fifo_v2_0_17 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../bd/design_1/ip/design_1_xlslice_0_0/sim/design_1_xlslice_0_0.v" \
"../../../bd/design_1/ip/design_1_task_router_0_0/sim/design_1_task_router_0_0.v" \

vlog -work xlconcat_v2_1_7  -incr -v2k5 "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_22 -l processing_system7_vip_v1_0_24 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_36 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_switch_v1_1_35 -l axis_data_fifo_v2_0_17 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../../fpga.gen/sources_1/bd/design_1/ipshared/9c1a/hdl/xlconcat_v2_1_vl_rfs.v" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_22 -l processing_system7_vip_v1_0_24 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_36 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_switch_v1_1_35 -l axis_data_fifo_v2_0_17 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../bd/design_1/ip/design_1_xlconcat_0_0/sim/design_1_xlconcat_0_0.v" \
"../../../bd/design_1/ip/design_1_scheduler_0_0/sim/design_1_scheduler_0_0.v" \
"../../../bd/design_1/ip/design_1_xlconcat_1_0/sim/design_1_xlconcat_1_0.v" \
"../../../bd/design_1/ip/design_1_rgb_0_0/sim/design_1_rgb_0_0.v" \
"../../../bd/design_1/ip/design_1_axis_data_fifo_1_1/sim/design_1_axis_data_fifo_1_1.v" \
"../../../bd/design_1/ip/design_1_spi_master_1_1/sim/design_1_spi_master_1_1.v" \
"../../../bd/design_1/ip/design_1_xlslice_1_0/sim/design_1_xlslice_1_0.v" \
"../../../bd/design_1/ip/design_1_axis_data_fifo_2_1/sim/design_1_axis_data_fifo_2_1.v" \
"../../../bd/design_1/ip/design_1_spi_master_2_0/sim/design_1_spi_master_2_0.v" \
"../../../bd/design_1/ip/design_1_xlslice_2_0/sim/design_1_xlslice_2_0.v" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/design_1/ip/design_1_rst_ps7_0_250M_0/sim/design_1_rst_ps7_0_250M_0.vhd" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../fpga.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/alexolaru131/Xilinx/2025.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_22 -l processing_system7_vip_v1_0_24 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_36 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_switch_v1_1_35 -l axis_data_fifo_v2_0_17 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../bd/design_1/sim/design_1.v" \

vlog -work xil_defaultlib \
"glbl.v"

