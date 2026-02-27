transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vcom -93 -work work {C:/Users/jrog1/OneDrive/Desktop/Semester 6/ECSE 325/ECSE325_Lab2/g58_sine_oscillator.vhd}

vcom -93 -work work {C:/Users/jrog1/OneDrive/Desktop/Semester 6/ECSE 325/ECSE325_Lab2/sine_oscillator_tb.vhd}

vsim -t 1ps -L altera -L lpm -L sgate -L altera_mf -L altera_lnsim -L cyclonev -L rtl_work -L work -voptargs="+acc"  testbench

add wave *
view structure
view signals
run -all
