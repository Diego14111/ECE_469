onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -label "Sel" -radix unsigned /mux_2by1_testbench/Sel
add wave -noupdate -label "D0" -radix unsigned /mux_2by1_testbench/D0
add wave -noupdate -label "D1" -radix unsigned /mux_2by1_testbench/D1
add wave -noupdate -label "Out" -radix unsigned /mux_2by1_testbench/Out

TreeUpdate [SetDefaultTree]
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -timelineunits ns
update
