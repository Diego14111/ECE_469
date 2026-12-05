onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -radix hexadecimal /mux_2by1_testbench/D0
add wave -noupdate -radix hexadecimal /mux_2by1_testbench/D1
add wave -noupdate /mux_2by1_testbench/Enable
add wave -noupdate /mux_2by1_testbench/Sel
add wave -noupdate /mux_2by1_testbench/k
add wave -noupdate -radix hexadecimal /mux_2by1_testbench/out
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {653 ps} 0}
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
WaveRestoreZoom {0 ps} {1 ns}
