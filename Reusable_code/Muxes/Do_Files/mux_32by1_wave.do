onerror {resume}
quietly WaveActivateNextPane {} 0

add wave -noupdate -label "Sel" -radix unsigned /mux_32by1_testbench/Sel
add wave -noupdate -label "D0" -radix unsigned /mux_32by1_testbench/D0
add wave -noupdate -label "D1" -radix unsigned /mux_32by1_testbench/D1
add wave -noupdate -label "D2" -radix unsigned /mux_32by1_testbench/D2
add wave -noupdate -label "D3" -radix unsigned /mux_32by1_testbench/D3
add wave -noupdate -label "D4" -radix unsigned /mux_32by1_testbench/D4
add wave -noupdate -label "D5" -radix unsigned /mux_32by1_testbench/D5
add wave -noupdate -label "D6" -radix unsigned /mux_32by1_testbench/D6
add wave -noupdate -label "D7" -radix unsigned /mux_32by1_testbench/D7
add wave -noupdate -label "D8" -radix unsigned /mux_32by1_testbench/D8
add wave -noupdate -label "D9" -radix unsigned /mux_32by1_testbench/D9
add wave -noupdate -label "D10" -radix unsigned /mux_32by1_testbench/D10
add wave -noupdate -label "D11" -radix unsigned /mux_32by1_testbench/D11
add wave -noupdate -label "D12" -radix unsigned /mux_32by1_testbench/D12
add wave -noupdate -label "D13" -radix unsigned /mux_32by1_testbench/D13
add wave -noupdate -label "D14" -radix unsigned /mux_32by1_testbench/D14
add wave -noupdate -label "D15" -radix unsigned /mux_32by1_testbench/D15
add wave -noupdate -label "D16" -radix unsigned /mux_32by1_testbench/D16
add wave -noupdate -label "D17" -radix unsigned /mux_32by1_testbench/D17
add wave -noupdate -label "D18" -radix unsigned /mux_32by1_testbench/D18
add wave -noupdate -label "D19" -radix unsigned /mux_32by1_testbench/D19
add wave -noupdate -label "D20" -radix unsigned /mux_32by1_testbench/D20
add wave -noupdate -label "D21" -radix unsigned /mux_32by1_testbench/D21
add wave -noupdate -label "D22" -radix unsigned /mux_32by1_testbench/D22
add wave -noupdate -label "D23" -radix unsigned /mux_32by1_testbench/D23
add wave -noupdate -label "D24" -radix unsigned /mux_32by1_testbench/D24
add wave -noupdate -label "D25" -radix unsigned /mux_32by1_testbench/D25
add wave -noupdate -label "D26" -radix unsigned /mux_32by1_testbench/D26
add wave -noupdate -label "D27" -radix unsigned /mux_32by1_testbench/D27
add wave -noupdate -label "D28" -radix unsigned /mux_32by1_testbench/D28
add wave -noupdate -label "D29" -radix unsigned /mux_32by1_testbench/D29
add wave -noupdate -label "D30" -radix unsigned /mux_32by1_testbench/D30
add wave -noupdate -label "D31" -radix unsigned /mux_32by1_testbench/D31
add wave -noupdate -label "Out" -radix unsigned /mux_32by1_testbench/Out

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
