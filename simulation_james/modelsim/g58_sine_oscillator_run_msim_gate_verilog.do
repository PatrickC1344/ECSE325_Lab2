transcript on
if {[file exists gate_work]} {
	vdel -lib gate_work -all
}
vlib gate_work
vmap work gate_work

vlog -vlog01compat -work work +incdir+. {C:/Users/jrog1/OneDrive/Desktop/Semester 6/ECSE 325/ECSE325_Lab2/simulation/modelsim/g58_sine_oscillator.vo}

vcom -93 -work work {C:/Users/jrog1/OneDrive/Desktop/Semester 6/ECSE 325/ECSE325_Lab2/sine_oscillator_tb.vhd}

vsim -t 1ps +transport_int_delays +transport_path_delays -L altera_ver -L altera_lnsim_ver -L cyclonev_ver -L lpm_ver -L sgate_ver -L cyclonev_hssi_ver -L altera_mf_ver -L cyclonev_pcie_hip_ver -L gate_work -L work -voptargs="+acc"  testbench

add wave *
view structure
view signals
run -all
