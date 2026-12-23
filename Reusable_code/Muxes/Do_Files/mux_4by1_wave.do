onerror {resume}
quietly WaveActivateNextPane {} 0

add wave -noupdate -label "Sel" -radix unsigned /mux_4by1_testbench/Sel
add wave -noupdate -label "D0" -radix unsigned /mux_4by1_testbench/D0
add wave -noupdate -label "D1" -radix unsigned /mux_4by1_testbench/D1
add wave -noupdate -label "D2" -radix unsigned /mux_4by1_testbench/D2
add wave -noupdate -label "D3" -radix unsigned /mux_4by1_testbench/D3
add wave -noupdate -label "Out" -radix unsigned /mux_4by1_testbench/Out

TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {3066 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ps
update
WaveRestoreZoom {3050 ps} {4050 ps}
