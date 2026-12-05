onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /Adder_testbench/A
add wave -noupdate /Adder_testbench/B
add wave -noupdate /Adder_testbench/Cin
add wave -noupdate /Adder_testbench/Cout
add wave -noupdate /Adder_testbench/Enable
add wave -noupdate /Adder_testbench/L
add wave -noupdate /Adder_testbench/i
add wave -noupdate /Adder_testbench/j
add wave -noupdate /Adder_testbench/k
add wave -noupdate /Adder_testbench/out
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {8832000 ps} 0}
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
WaveRestoreZoom {435200 ps} {16819200 ps}
