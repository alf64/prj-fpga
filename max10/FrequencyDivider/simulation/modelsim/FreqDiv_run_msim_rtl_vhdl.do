transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vcom -2008 -work work {C:/dev/code/private/prj-fpga/max10/FrequencyDivider/FreqDiv.vhd}

vcom -2008 -work work {C:/dev/code/private/prj-fpga/max10/FrequencyDivider/simulation/modelsim/FreqDiv_tb.vhd}

vsim -t 1ps -L altera -L lpm -L sgate -L altera_mf -L altera_lnsim -L fiftyfivenm -L rtl_work -L work -voptargs="+acc"  FreqDiv_vhd_tst

add wave *
view structure
view signals
run 2 ms
