onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -divider {Clock and progress}
add wave -noupdate /Single_Cycle_CPU_testbench/clk
add wave -noupdate /Single_Cycle_CPU_testbench/reset
add wave -noupdate -radix unsigned /Single_Cycle_CPU_testbench/cycles
add wave -noupdate /Single_Cycle_CPU_testbench/done
add wave -noupdate /Single_Cycle_CPU_testbench/passed
add wave -noupdate -divider {Program counter}
add wave -noupdate -radix hexadecimal /Single_Cycle_CPU_testbench/dut/PC
add wave -noupdate -radix hexadecimal /Single_Cycle_CPU_testbench/dut/instruction
add wave -noupdate -radix hexadecimal /Single_Cycle_CPU_testbench/dut/next_PC
add wave -noupdate -divider {Stored flags}
add wave -noupdate /Single_Cycle_CPU_testbench/dut/old_negative
add wave -noupdate /Single_Cycle_CPU_testbench/dut/old_zero
add wave -noupdate /Single_Cycle_CPU_testbench/dut/old_overflow
add wave -noupdate /Single_Cycle_CPU_testbench/dut/old_carry_out
add wave -noupdate -divider Datapath
add wave -noupdate -radix decimal /Single_Cycle_CPU_testbench/dut/Da
add wave -noupdate -radix decimal /Single_Cycle_CPU_testbench/dut/Db
add wave -noupdate -radix decimal /Single_Cycle_CPU_testbench/dut/ALU_out
add wave -noupdate -radix decimal /Single_Cycle_CPU_testbench/dut/Dw
add wave -noupdate /Single_Cycle_CPU_testbench/dut/RegWrite
add wave -noupdate /Single_Cycle_CPU_testbench/dut/WrEn
add wave -noupdate /Single_Cycle_CPU_testbench/dut/Read_enable
add wave -noupdate /Single_Cycle_CPU_testbench/dut/Flag_enable
add wave -noupdate -divider Registers
add wave -noupdate -label X0 -radix decimal {/Single_Cycle_CPU_testbench/dut/REGFILE/data_out[0]}
add wave -noupdate -label X1 -radix decimal {/Single_Cycle_CPU_testbench/dut/REGFILE/data_out[1]}
add wave -noupdate -label X2 -radix decimal {/Single_Cycle_CPU_testbench/dut/REGFILE/data_out[2]}
add wave -noupdate -label X3 -radix decimal {/Single_Cycle_CPU_testbench/dut/REGFILE/data_out[3]}
add wave -noupdate -label X4 -radix decimal {/Single_Cycle_CPU_testbench/dut/REGFILE/data_out[4]}
add wave -noupdate -label X5 -radix decimal {/Single_Cycle_CPU_testbench/dut/REGFILE/data_out[5]}
add wave -noupdate -label X6 -radix decimal {/Single_Cycle_CPU_testbench/dut/REGFILE/data_out[6]}
add wave -noupdate -label X7 -radix decimal {/Single_Cycle_CPU_testbench/dut/REGFILE/data_out[7]}
add wave -noupdate -label X8 -radix decimal {/Single_Cycle_CPU_testbench/dut/REGFILE/data_out[8]}
add wave -noupdate -label X9 -radix decimal {/Single_Cycle_CPU_testbench/dut/REGFILE/data_out[9]}
add wave -noupdate -label X10 -radix decimal {/Single_Cycle_CPU_testbench/dut/REGFILE/data_out[10]}
add wave -noupdate -label X11 -radix decimal {/Single_Cycle_CPU_testbench/dut/REGFILE/data_out[11]}
add wave -noupdate -label X12 -radix decimal {/Single_Cycle_CPU_testbench/dut/REGFILE/data_out[12]}
add wave -noupdate -label X13 -radix decimal {/Single_Cycle_CPU_testbench/dut/REGFILE/data_out[13]}
add wave -noupdate -label X14 -radix decimal {/Single_Cycle_CPU_testbench/dut/REGFILE/data_out[14]}
add wave -noupdate -label X15 -radix decimal {/Single_Cycle_CPU_testbench/dut/REGFILE/data_out[15]}
add wave -noupdate -label X16 -radix decimal {/Single_Cycle_CPU_testbench/dut/REGFILE/data_out[16]}
add wave -noupdate -label X17 -radix decimal {/Single_Cycle_CPU_testbench/dut/REGFILE/data_out[17]}
add wave -noupdate -label X18 -radix decimal {/Single_Cycle_CPU_testbench/dut/REGFILE/data_out[18]}
add wave -noupdate -label X19 -radix decimal {/Single_Cycle_CPU_testbench/dut/REGFILE/data_out[19]}
add wave -noupdate -label X20 -radix decimal {/Single_Cycle_CPU_testbench/dut/REGFILE/data_out[20]}
add wave -noupdate -label X21 -radix decimal {/Single_Cycle_CPU_testbench/dut/REGFILE/data_out[21]}
add wave -noupdate -label X22 -radix decimal {/Single_Cycle_CPU_testbench/dut/REGFILE/data_out[22]}
add wave -noupdate -label X23 -radix decimal {/Single_Cycle_CPU_testbench/dut/REGFILE/data_out[23]}
add wave -noupdate -label X24 -radix decimal {/Single_Cycle_CPU_testbench/dut/REGFILE/data_out[24]}
add wave -noupdate -label X25 -radix decimal {/Single_Cycle_CPU_testbench/dut/REGFILE/data_out[25]}
add wave -noupdate -label X26 -radix decimal {/Single_Cycle_CPU_testbench/dut/REGFILE/data_out[26]}
add wave -noupdate -label X27 -radix decimal {/Single_Cycle_CPU_testbench/dut/REGFILE/data_out[27]}
add wave -noupdate -label X28 -radix decimal {/Single_Cycle_CPU_testbench/dut/REGFILE/data_out[28]}
add wave -noupdate -label X29 -radix decimal {/Single_Cycle_CPU_testbench/dut/REGFILE/data_out[29]}
add wave -noupdate -label X30 -radix decimal {/Single_Cycle_CPU_testbench/dut/REGFILE/data_out[30]}
add wave -noupdate -label X31 -radix decimal {/Single_Cycle_CPU_testbench/dut/REGFILE/data_out[31]}
add wave -noupdate -divider {Data memory}
add wave -noupdate -radix hexadecimal /Single_Cycle_CPU_testbench/dut/meme/mem
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ps} 0}
quietly wave cursor active 0
configure wave -namecolwidth 240
configure wave -valuecolwidth 160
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
WaveRestoreZoom {0 ps} {24675 ns}
