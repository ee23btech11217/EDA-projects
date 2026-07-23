# config.tcl
set ::env(DESIGN_NAME) "shift_reg"  ;
set ::env(VERILOG_FILES) [glob $::env(DESIGN_DIR)/shift.v]

set ::env(PDK) "sky130A"
set ::env(STD_CELL_LIBRARY) "sky130_fd_sc_hd"

# Set the clock info 
set ::env(CLOCK_PORT) "clk"
set ::env(CLOCK_PERIOD) 10.0

# Basic settings to make it simple
set ::env(FP_CORE_UTIL) 40
set ::env(PL_TARGET_DENSITY) 0.5
