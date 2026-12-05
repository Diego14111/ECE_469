onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -divider {Clock and progress}
add wave -noupdate /Five_Stage_CPU_testbench/clk
add wave -noupdate /Five_Stage_CPU_testbench/reset
add wave -noupdate -radix unsigned /Five_Stage_CPU_testbench/cycles
add wave -noupdate /Five_Stage_CPU_testbench/halted
add wave -noupdate /Five_Stage_CPU_testbench/done
add wave -noupdate /Five_Stage_CPU_testbench/passed
add wave -noupdate -divider {IF}
add wave -noupdate -radix hexadecimal /Five_Stage_CPU_testbench/dut/IF.PC
add wave -noupdate -radix hexadecimal /Five_Stage_CPU_testbench/dut/IF.Instructions
add wave -noupdate -radix hexadecimal /Five_Stage_CPU_testbench/dut/IF.Choosen_PC
add wave -noupdate -divider {RF}
add wave -noupdate -radix hexadecimal /Five_Stage_CPU_testbench/dut/RF.Instructions
add wave -noupdate -radix hexadecimal /Five_Stage_CPU_testbench/dut/RF.PC
add wave -noupdate -radix hexadecimal /Five_Stage_CPU_testbench/dut/RF.Adder_out_1
add wave -noupdate /Five_Stage_CPU_testbench/dut/RF.Branch_Taken
add wave -noupdate /Five_Stage_CPU_testbench/dut/RF.RdtoPC
add wave -noupdate -radix binary /Five_Stage_CPU_testbench/dut/RF.ForwardA
add wave -noupdate -radix binary /Five_Stage_CPU_testbench/dut/RF.ForwardB
add wave -noupdate -radix decimal /Five_Stage_CPU_testbench/dut/RF.Da_Forwarded
add wave -noupdate -radix decimal /Five_Stage_CPU_testbench/dut/RF.Db_Forwarded
add wave -noupdate -radix unsigned /Five_Stage_CPU_testbench/dut/RF.Aw
add wave -noupdate /Five_Stage_CPU_testbench/dut/RF.RegWrite
add wave -noupdate -divider {EX}
add wave -noupdate -radix decimal /Five_Stage_CPU_testbench/dut/EX.Da
add wave -noupdate -radix decimal /Five_Stage_CPU_testbench/dut/EX.RegALU_Result
add wave -noupdate -radix decimal /Five_Stage_CPU_testbench/dut/EX.EX_result
add wave -noupdate -radix binary /Five_Stage_CPU_testbench/dut/EX.ALU_OP
add wave -noupdate -radix unsigned /Five_Stage_CPU_testbench/dut/EX.Aw
add wave -noupdate /Five_Stage_CPU_testbench/dut/EX.RegWrite
add wave -noupdate /Five_Stage_CPU_testbench/dut/EX.Flag_enable
add wave -noupdate /Five_Stage_CPU_testbench/dut/EX.new_negative
add wave -noupdate /Five_Stage_CPU_testbench/dut/EX.new_zero
add wave -noupdate /Five_Stage_CPU_testbench/dut/EX.new_overflow
add wave -noupdate /Five_Stage_CPU_testbench/dut/EX.new_carry_out
add wave -noupdate -divider {MEM}
add wave -noupdate -radix decimal /Five_Stage_CPU_testbench/dut/MEM.ALU_out
add wave -noupdate -radix decimal /Five_Stage_CPU_testbench/dut/MEM.Db
add wave -noupdate -radix decimal /Five_Stage_CPU_testbench/dut/MEM.Dw
add wave -noupdate -radix unsigned /Five_Stage_CPU_testbench/dut/MEM.Aw
add wave -noupdate /Five_Stage_CPU_testbench/dut/MEM.RegWrite
add wave -noupdate /Five_Stage_CPU_testbench/dut/MEM.WrEn
add wave -noupdate /Five_Stage_CPU_testbench/dut/MEM.Read_enable
add wave -noupdate -divider {WB}
add wave -noupdate -radix decimal /Five_Stage_CPU_testbench/dut/MEM_Saved.Dw
add wave -noupdate -radix unsigned /Five_Stage_CPU_testbench/dut/MEM_Saved.Aw
add wave -noupdate /Five_Stage_CPU_testbench/dut/MEM_Saved.RegWrite
add wave -noupdate -divider {Registers}
add wave -noupdate -label X0 -radix decimal {/Five_Stage_CPU_testbench/dut/REGFILE/data_out[0]}
add wave -noupdate -label X1 -radix decimal {/Five_Stage_CPU_testbench/dut/REGFILE/data_out[1]}
add wave -noupdate -label X2 -radix decimal {/Five_Stage_CPU_testbench/dut/REGFILE/data_out[2]}
add wave -noupdate -label X3 -radix decimal {/Five_Stage_CPU_testbench/dut/REGFILE/data_out[3]}
add wave -noupdate -label X4 -radix decimal {/Five_Stage_CPU_testbench/dut/REGFILE/data_out[4]}
add wave -noupdate -label X5 -radix decimal {/Five_Stage_CPU_testbench/dut/REGFILE/data_out[5]}
add wave -noupdate -label X6 -radix decimal {/Five_Stage_CPU_testbench/dut/REGFILE/data_out[6]}
add wave -noupdate -label X7 -radix decimal {/Five_Stage_CPU_testbench/dut/REGFILE/data_out[7]}
add wave -noupdate -label X8 -radix decimal {/Five_Stage_CPU_testbench/dut/REGFILE/data_out[8]}
add wave -noupdate -label X9 -radix decimal {/Five_Stage_CPU_testbench/dut/REGFILE/data_out[9]}
add wave -noupdate -label X10 -radix decimal {/Five_Stage_CPU_testbench/dut/REGFILE/data_out[10]}
add wave -noupdate -label X11 -radix decimal {/Five_Stage_CPU_testbench/dut/REGFILE/data_out[11]}
add wave -noupdate -label X12 -radix decimal {/Five_Stage_CPU_testbench/dut/REGFILE/data_out[12]}
add wave -noupdate -label X13 -radix decimal {/Five_Stage_CPU_testbench/dut/REGFILE/data_out[13]}
add wave -noupdate -label X14 -radix decimal {/Five_Stage_CPU_testbench/dut/REGFILE/data_out[14]}
add wave -noupdate -label X15 -radix decimal {/Five_Stage_CPU_testbench/dut/REGFILE/data_out[15]}
add wave -noupdate -label X16 -radix decimal {/Five_Stage_CPU_testbench/dut/REGFILE/data_out[16]}
add wave -noupdate -label X17 -radix decimal {/Five_Stage_CPU_testbench/dut/REGFILE/data_out[17]}
add wave -noupdate -label X18 -radix decimal {/Five_Stage_CPU_testbench/dut/REGFILE/data_out[18]}
add wave -noupdate -label X19 -radix decimal {/Five_Stage_CPU_testbench/dut/REGFILE/data_out[19]}
add wave -noupdate -label X20 -radix decimal {/Five_Stage_CPU_testbench/dut/REGFILE/data_out[20]}
add wave -noupdate -label X21 -radix decimal {/Five_Stage_CPU_testbench/dut/REGFILE/data_out[21]}
add wave -noupdate -label X22 -radix decimal {/Five_Stage_CPU_testbench/dut/REGFILE/data_out[22]}
add wave -noupdate -label X23 -radix decimal {/Five_Stage_CPU_testbench/dut/REGFILE/data_out[23]}
add wave -noupdate -label X24 -radix decimal {/Five_Stage_CPU_testbench/dut/REGFILE/data_out[24]}
add wave -noupdate -label X25 -radix decimal {/Five_Stage_CPU_testbench/dut/REGFILE/data_out[25]}
add wave -noupdate -label X26 -radix decimal {/Five_Stage_CPU_testbench/dut/REGFILE/data_out[26]}
add wave -noupdate -label X27 -radix decimal {/Five_Stage_CPU_testbench/dut/REGFILE/data_out[27]}
add wave -noupdate -label X28 -radix decimal {/Five_Stage_CPU_testbench/dut/REGFILE/data_out[28]}
add wave -noupdate -label X29 -radix decimal {/Five_Stage_CPU_testbench/dut/REGFILE/data_out[29]}
add wave -noupdate -label X30 -radix decimal {/Five_Stage_CPU_testbench/dut/REGFILE/data_out[30]}
add wave -noupdate -label X31 -radix decimal {/Five_Stage_CPU_testbench/dut/REGFILE/data_out[31]}
add wave -noupdate -divider {Data memory}
add wave -noupdate -radix hexadecimal /Five_Stage_CPU_testbench/dut/meme/mem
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
