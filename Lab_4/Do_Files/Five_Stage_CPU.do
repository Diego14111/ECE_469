# Run arms/test01_AddiB.arm, or: do Five_Stage_CPU.do arms/test11_Sort.arm
# run_all_five_stage.do passes "reuse" after its first test to skip recompilation.
onerror {abort all}
onbreak {abort all}
catch {quit -sim}
cd [file dirname [file normalize [info script]]]
set cpu_benchmark arms/test01_AddiB.arm
if {$argc > 0} {set cpu_benchmark $1}
if {![file isfile $cpu_benchmark]} {error "Benchmark not found: $cpu_benchmark"}
set cpu_reuse_compiled 0
if {$argc > 1} {
    if {$2 ne "reuse" || $argc > 2} {error "Usage: do Five_Stage_CPU.do ?file.arm? ?reuse?"}
    set cpu_reuse_compiled 1
}
file mkdir results
set cpu_result_name five_stage_default
if {$cpu_benchmark ne ""} {set cpu_result_name "five_stage_[file rootname [file tail $cpu_benchmark]]"}
transcript file [file join results "${cpu_result_name}.log"]
transcript on

if {!$cpu_reuse_compiled} {
    vlib work
    vmap work work
    vlog -sv +incdir+. "./Five_Stage_CPU.sv"
    vlog -sv +incdir+. "./IF_Instruction_Fetch.sv"
    vlog -sv +incdir+. "./RF_Register_Fetch.sv"
    vlog -sv +incdir+. "./EX_Execute.sv"
    vlog -sv +incdir+. "./MEM_Register_Fetch.sv"
    vlog -sv +incdir+. "./Flip_Flop_For_Loop.sv"
    vlog -sv +incdir+. "./Forwarding_Unit.sv"
    vlog -sv +incdir+. "./Forward_Select.sv"
    vlog -sv +incdir+. "./Zero_Checker.sv"
    vlog -sv +incdir+. "./mux_8by1.sv"
    vlog -sv +incdir+. "./mux_32by1.sv"
    vlog -sv +incdir+. "./mux_64by32by1.sv"
    vlog -sv +incdir+. "./D_FF.sv"
    vlog -sv +incdir+. "./Decoder_5by32.sv"
    vlog -sv +incdir+. "./Enable.sv"
    vlog -sv +incdir+. "./regfile.sv"
    vlog -sv +incdir+. "./decoder_3by8.sv"
    vlog -sv +incdir+. "./register.sv"
    vlog -sv +incdir+. "./alu.sv"
    vlog -sv +incdir+. "./ALU_Add.sv"
    vlog -sv +incdir+. "./Adder.sv"
    vlog -sv +incdir+. "./ALU_Subtract.sv"
    vlog -sv +incdir+. "./Sign_or_Zero_Extender.sv"
    vlog -sv +incdir+. "./Shifter.sv"
    vlog -sv +incdir+. "./datamem.sv"
    vlog -sv +incdir+. "./instructmem.sv"
    vlog -sv +incdir+. "./Control_Logic.sv"
    vlog -sv +incdir+. "./mux_2by1.sv"
    vlog -sv +incdir+. "./mux_4by1.sv"
}

set cpu_wlf [file join results "${cpu_result_name}.wlf"]
if {$cpu_benchmark eq ""} {
    vsim -voptargs="+acc" -t 1ps -wlf $cpu_wlf -lib work Five_Stage_CPU_testbench
} else {
    vsim -voptargs="+acc" -t 1ps -wlf $cpu_wlf -lib work Five_Stage_CPU_testbench \
        "+BENCHMARK=$cpu_benchmark" "+TEST_NAME=[file tail $cpu_benchmark]"
}
view wave
view structure
view signals
delete wave *
do Five_Stage_CPU_wave.do
onerror {abort all}
# The testbench stops scheduling clock edges when done becomes 1.
# run -all then returns normally without a $stop/resume breakpoint.
run -all
wave zoom full

set cpu_last_status FAIL
set cpu_last_cycles [examine -radix unsigned sim:/Five_Stage_CPU_testbench/cycles]
if {[examine -radix unsigned sim:/Five_Stage_CPU_testbench/done] eq "1"} {
    if {[examine -radix unsigned sim:/Five_Stage_CPU_testbench/passed] eq "1"} {
        set cpu_last_status PASS
    } elseif {[examine -radix unsigned sim:/Five_Stage_CPU_testbench/halted] eq "1" &&
              [examine -radix unsigned sim:/Five_Stage_CPU_testbench/errors] eq "0" &&
              [examine -radix unsigned sim:/Five_Stage_CPU_testbench/checks_available] eq "0"} {
        set cpu_last_status UNVERIFIED
    }
}
puts "$cpu_result_name: $cpu_last_status ($cpu_last_cycles cycles)"
