vlib work
vlog carry_look_ahead_adder_tb.v
vsim -voptargs="+acc" work.tb
add wave -r *
run -all

