onerror {resume}
quietly WaveActivateNextPane {} 0
onerror {resume}
quietly WaveActivateNextPane {} 0

add wave -radix decimal /alu_testbench/A
add wave -radix decimal /alu_testbench/B
add wave -radix decimal /alu_testbench/result
add wave -radix decimal /alu_testbench/sum

add wave -radix unsigned /alu_testbench/cntrl
add wave -radix unsigned /alu_testbench/delay
add wave -radix unsigned /alu_testbench/i
add wave -radix unsigned /alu_testbench/overflow_r

add wave /alu_testbench/carry_out
add wave /alu_testbench/carry_over
add wave /alu_testbench/negative
add wave /alu_testbench/overflow
add wave /alu_testbench/zero

update
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {3976945380 ps} 0}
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
configure wave -timelineunits ns
update
WaveRestoreZoom {30064771072 ps} {38654705664 ps}
