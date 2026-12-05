onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /ALU_Subtract_testbench/A
add wave -noupdate /ALU_Subtract_testbench/B
add wave -noupdate /ALU_Subtract_testbench/Enable
add wave -noupdate /ALU_Subtract_testbench/carry_out
add wave -noupdate /ALU_Subtract_testbench/negative
add wave -noupdate /ALU_Subtract_testbench/overflow
add wave -noupdate /ALU_Subtract_testbench/result
add wave -noupdate /ALU_Subtract_testbench/zero
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ps} 0}
quietly wave cursor active 0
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
WaveRestoreZoom {119999050 ps} {120000050 ps}
