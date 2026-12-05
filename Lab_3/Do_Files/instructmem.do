# Set target module
if {$argc > 0} {
    set module $1
} else {
    set module instructmem
}

# Create work library
vlib work

# Compile Verilog
#     We can include all SystemVerilog files in the current folder using the
#     following line:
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
vlog -sv "./regstim.sv"
vlog -sv "./register.sv"
vlog -sv "./alustim.sv"
vlog -sv "./alu.sv"
vlog -sv "./ALU_Add.sv"
vlog -sv "./Adder.sv"
vlog -sv "./ALU_Subtract.sv"
vlog -sv "./Zero_Checker.sv"
vlog -sv "./Sign_or_Zero_Extender.sv"
vlog -sv "./Shifter.sv"
vlog -sv "./datamem.sv"
vlog -sv "./instructmem.sv"

#     This uses the asterisk (*) to match all files ending in ".sv" at once.
#     NOTE: If you have incomplete files in the current folder, they will be
#     picked up, and will probably fail to compile. Delete any old/unused
#     files, or include only the specific files you need.

# Call vsim to invoke simulator
#     Make sure the last item on the line is the name of the testbench module
#     you want to execute.
vsim -voptargs="+acc" -t 1ps -lib work instructmem_testbench

# Source the wave do file
#     This should be the file that sets up the signal window for the module you
#     are testing.
do ${module}_wave.do

# Make sure relevant windows are visible
view wave
view structure
view signals

# Run the simulation!
run -all

# vim: ft=tcl
