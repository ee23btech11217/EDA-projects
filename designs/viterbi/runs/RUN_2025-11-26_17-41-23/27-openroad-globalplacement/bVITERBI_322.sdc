###############################################################################
# Created by write_sdc
###############################################################################
current_design bVITERBI_322
###############################################################################
# Timing Constraints
###############################################################################
create_clock -name clock -period 20.0000 [get_ports {clock}]
set_clock_transition 0.1500 [get_clocks {clock}]
set_clock_uncertainty 0.2500 clock
set_propagated_clock [get_clocks {clock}]
set_input_delay 4.0000 -clock [get_clocks {clock}] -add_delay [get_ports {Rx[0]}]
set_input_delay 4.0000 -clock [get_clocks {clock}] -add_delay [get_ports {Rx[1]}]
set_input_delay 4.0000 -clock [get_clocks {clock}] -add_delay [get_ports {Rx[2]}]
set_input_delay 4.0000 -clock [get_clocks {clock}] -add_delay [get_ports {reset}]
set_input_delay 4.0000 -clock [get_clocks {clock}] -add_delay [get_ports {seq_ready}]
set_output_delay 4.0000 -clock [get_clocks {clock}] -add_delay [get_ports {Dx[0]}]
set_output_delay 4.0000 -clock [get_clocks {clock}] -add_delay [get_ports {Dx[1]}]
set_output_delay 4.0000 -clock [get_clocks {clock}] -add_delay [get_ports {oe}]
set_output_delay 4.0000 -clock [get_clocks {clock}] -add_delay [get_ports {sync_error}]
###############################################################################
# Environment
###############################################################################
set_load -pin_load 0.0334 [get_ports {oe}]
set_load -pin_load 0.0334 [get_ports {sync_error}]
set_load -pin_load 0.0334 [get_ports {Dx[1]}]
set_load -pin_load 0.0334 [get_ports {Dx[0]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {clock}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {reset}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {seq_ready}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {Rx[2]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {Rx[1]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {Rx[0]}]
###############################################################################
# Design Rules
###############################################################################
set_max_transition 0.7500 [current_design]
set_max_capacitance 0.2000 [current_design]
set_max_fanout 10.0000 [current_design]
