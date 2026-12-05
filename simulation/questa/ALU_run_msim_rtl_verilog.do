transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vlog  -work work +incdir+C:/Users/LOQ/Documents/GitHub/Logic-Design-Fall-2026-Project {C:/Users/LOQ/Documents/GitHub/Logic-Design-Fall-2026-Project/mux2to1_4bit.v}
vlog  -work work +incdir+C:/Users/LOQ/Documents/GitHub/Logic-Design-Fall-2026-Project {C:/Users/LOQ/Documents/GitHub/Logic-Design-Fall-2026-Project/mux4to1_8bit.v}

vlog  -work work +incdir+C:/Users/LOQ/Documents/GitHub/Logic-Design-Fall-2026-Project {C:/Users/LOQ/Documents/GitHub/Logic-Design-Fall-2026-Project/mux4to1_8bit_tb.v}

vsim -t 1ps -L altera_ver -L lpm_ver -L sgate_ver -L altera_mf_ver -L altera_lnsim_ver -L cyclonev_ver -L cyclonev_hssi_ver -L cyclonev_pcie_hip_ver -L rtl_work -L work -voptargs="+acc"  mux4to1_8bit_tb

add wave *
view structure
view signals
run -all
