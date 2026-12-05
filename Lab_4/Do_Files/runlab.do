# Set target module
if {$argc > 0} {
    set module $1
} else {
    set module DE1_SoC
}

# Create work library
vlib work

# Compile Verilog
#     We can include all SystemVerilog files in the current folder using the
#     following line:
vlog "./*.sv"
#     This uses the asterisk (*) to match all files ending in ".sv" at once.
#     NOTE: If you have incomplete files in the current folder, they will be
#     picked up, and will probably fail to compile. Delete any old/unused
#     files, or include only the specific files you need.

# --- ADDED: explicitly compile the requested module's testbench (if present) ---
# This avoids the "Could not find ${module}_testbench" error if your run uses
# a fixed file list elsewhere or if wildcard misses it for any reason.
if {[file exists "./${module}_testbench.sv"]} {
    vlog "./${module}_testbench.sv"
} else {
    puts "WARNING: ./${module}_testbench.sv not found in this folder."
}

# Call vsim to invoke simulator
#     Make sure the last item on the line is the name of the testbench module
#     you want to execute.
vsim -voptargs="+acc" -t 1ps -lib work ${module}_testbench

# Source the wave do file
#     This should be the file that sets up the signal window for the module you
#     are testing.
# --- ADDED: only do wave file if it exists, otherwise just add wave * ---
if {[file exists "./${module}_wave.do"]} {
    do ${module}_wave.do
} else {
    add wave *
}

# Make sure relevant windows are visible
view wave
view structure
view signals

# Run the simulation!
run -all

# vim: ft=tcl
