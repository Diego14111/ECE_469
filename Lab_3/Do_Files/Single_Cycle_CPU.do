# Run the default benchmark, or: do Single_Cycle_CPU.do test11_Sort.arm
# run_all.do passes "reuse" after its first test to skip recompilation.
onerror {abort all}
onbreak {abort all}
catch {quit -sim}
cd [file dirname [file normalize [info script]]]
set cpu_benchmark ""
if {$argc > 0} {
    set cpu_benchmark $1
    if {![file isfile $cpu_benchmark]} {error "Benchmark not found: $cpu_benchmark"}
}
set cpu_reuse_compiled 0
if {$argc > 1} {
    if {$2 ne "reuse" || $argc > 2} {error "Usage: do Single_Cycle_CPU.do ?file.arm? ?reuse?"}
    set cpu_reuse_compiled 1
}
file mkdir results
set cpu_result_name default
if {$cpu_benchmark ne ""} {set cpu_result_name [file rootname [file tail $cpu_benchmark]]}
transcript file [file join results "${cpu_result_name}.log"]
transcript on

if {!$cpu_reuse_compiled} {
    vlib work
    vmap work work
    vlog -sv "./Single_Cycle_CPU.sv"
    vlog -sv "./Zero_Checker.sv"
    vlog -sv "./mux_8by1.sv"
    vlog -sv "./mux_32by1.sv"
    vlog -sv "./mux_64by32by1.sv"
    vlog -sv "./D_FF.sv"
    vlog -sv "./Decoder_5by32.sv"
    vlog -sv "./Enable.sv"
    vlog -sv "./regfile.sv"
    vlog -sv "./decoder_3by8.sv"
    vlog -sv "./register.sv"
    vlog -sv "./alu.sv"
    vlog -sv "./ALU_Add.sv"
    vlog -sv "./Adder.sv"
    vlog -sv "./ALU_Subtract.sv"
    vlog -sv "./Sign_or_Zero_Extender.sv"
    vlog -sv "./Shifter.sv"
    vlog -sv "./datamem.sv"
    vlog -sv "./instructmem.sv"
    vlog -sv ./Control_Logic.sv
    vlog -sv ./mux_2by1.sv
    vlog -sv ./mux_4by1.sv
}

set cpu_wlf [file join results "${cpu_result_name}.wlf"]
if {$cpu_benchmark eq ""} {
    vsim -voptargs="+acc" -t 1ps -wlf $cpu_wlf -lib work Single_Cycle_CPU_testbench
} else {
    vsim -voptargs="+acc" -t 1ps -wlf $cpu_wlf -lib work Single_Cycle_CPU_testbench \
        "+BENCHMARK=$cpu_benchmark" "+TEST_NAME=[file tail $cpu_benchmark]"
}
view wave
view structure
view signals
delete wave *
do Single_Cycle_CPU_wave.do
onerror {abort all}
# The testbench stops scheduling clock edges when done becomes 1.
# run -all then returns normally without a $stop/resume breakpoint.
run -all
wave zoom full

set cpu_last_status FAIL
set cpu_last_cycles [examine -radix unsigned sim:/Single_Cycle_CPU_testbench/cycles]
if {[examine -radix unsigned sim:/Single_Cycle_CPU_testbench/done] eq "1"} {
    if {[examine -radix unsigned sim:/Single_Cycle_CPU_testbench/passed] eq "1"} {
        set cpu_last_status PASS
    } elseif {[examine -radix unsigned sim:/Single_Cycle_CPU_testbench/halted] eq "1" &&
              [examine -radix unsigned sim:/Single_Cycle_CPU_testbench/errors] eq "0" &&
              [examine -radix unsigned sim:/Single_Cycle_CPU_testbench/checks_available] eq "0"} {
        set cpu_last_status UNVERIFIED
    }
}
puts "$cpu_result_name: $cpu_last_status ($cpu_last_cycles cycles)"
