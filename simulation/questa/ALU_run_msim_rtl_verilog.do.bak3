transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vlog  -work work +incdir+C:/Users/Abdulrahman\ Essam/Documents/alu_project/common_modules {C:/Users/Abdulrahman Essam/Documents/alu_project/common_modules/full_adder.v}
vlog  -work work +incdir+C:/Users/Abdulrahman\ Essam/Documents/alu_project/common_modules {C:/Users/Abdulrahman Essam/Documents/alu_project/common_modules/fourbit_adder.v}
vlog  -work work +incdir+C:/Users/Abdulrahman\ Essam/Documents/alu_project/common_modules {C:/Users/Abdulrahman Essam/Documents/alu_project/common_modules/fourbit_inverter.v}
vlog  -work work +incdir+C:/Users/Abdulrahman\ Essam/Documents/alu_project/common_modules {C:/Users/Abdulrahman Essam/Documents/alu_project/common_modules/mux2to1_fourbit.v}
vlog  -work work +incdir+C:/Users/Abdulrahman\ Essam/Documents/alu_project/common_modules {C:/Users/Abdulrahman Essam/Documents/alu_project/common_modules/fourbit_negator.v}
vlog  -work work +incdir+C:/Users/Abdulrahman\ Essam/Documents/alu_project/common_modules {C:/Users/Abdulrahman Essam/Documents/alu_project/common_modules/eightbit_negator.v}
vlog  -work work +incdir+C:/Users/Abdulrahman\ Essam/Documents/alu_project/common_modules {C:/Users/Abdulrahman Essam/Documents/alu_project/common_modules/restore_stage_div.v}
vlog  -work work +incdir+C:/Users/Abdulrahman\ Essam/Documents/alu_project {C:/Users/Abdulrahman Essam/Documents/alu_project/div.v}

vlog  -work work +incdir+C:/Users/Abdulrahman\ Essam/Documents/alu_project {C:/Users/Abdulrahman Essam/Documents/alu_project/div_tb.v}

vsim -t 1ps -L altera_ver -L lpm_ver -L sgate_ver -L altera_mf_ver -L altera_lnsim_ver -L cyclonev_ver -L cyclonev_hssi_ver -L cyclonev_pcie_hip_ver -L rtl_work -L work -voptargs="+acc"  div_tb

add wave *
view structure
view signals
run -all
