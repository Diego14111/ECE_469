onerror {resume}
quietly WaveActivateNextPane {} 0

add wave -noupdate -label "Sel" -radix unsigned /mux_16by1_testbench/Sel
add wave -noupdate -label "D0" -radix unsigned /mux_16by1_testbench/D0
add wave -noupdate -label "D1" -radix unsigned /mux_16by1_testbench/D1
add wave -noupdate -label "D2" -radix unsigned /mux_16by1_testbench/D2
add wave -noupdate -label "D3" -radix unsigned /mux_16by1_testbench/D3
add wave -noupdate -label "D4" -radix unsigned /mux_16by1_testbench/D4
add wave -noupdate -label "D5" -radix unsigned /mux_16by1_testbench/D5
add wave -noupdate -label "D6" -radix unsigned /mux_16by1_testbench/D6
add wave -noupdate -label "D7" -radix unsigned /mux_16by1_testbench/D7
add wave -noupdate -label "D8" -radix unsigned /mux_16by1_testbench/D8
add wave -noupdate -label "D9" -radix unsigned /mux_16by1_testbench/D9
add wave -noupdate -label "D10" -radix unsigned /mux_16by1_testbench/D10
add wave -noupdate -label "D11" -radix unsigned /mux_16by1_testbench/D11
add wave -noupdate -label "D12" -radix unsigned /mux_16by1_testbench/D12
add wave -noupdate -label "D13" -radix unsigned /mux_16by1_testbench/D13
add wave -noupdate -label "D14" -radix unsigned /mux_16by1_testbench/D14
add wave -noupdate -label "D15" -radix unsigned /mux_16by1_testbench/D15
add wave -noupdate -label "Out" -radix unsigned /mux_16by1_testbench/Out

TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {651 ps} 0}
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
WaveRestoreZoom {0 ps} {16384 ps}
