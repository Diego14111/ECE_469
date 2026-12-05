# Run every .arm file in the arms folder on the five stage CPU. Known benchmarks are checked.
onerror {abort all}
onbreak {abort all}
cd [file dirname [file normalize [info script]]]
set cpu_all_tests {}
foreach cpu_candidate [lsort -dictionary [glob -nocomplain -types f arms/*.arm]] {
    if {![string match "._*" [file tail $cpu_candidate]]} {lappend cpu_all_tests $cpu_candidate}
}
if {[llength $cpu_all_tests] == 0} {error "No .arm benchmarks found"}
file mkdir results
set cpu_summary [open [file join results five_stage_summary.txt] w]
puts $cpu_summary "Benchmark\tResult\tCycles"
close $cpu_summary
set cpu_pass_count 0
set cpu_fail_count 0
set cpu_unverified_count 0
set cpu_test_index 0
puts "Compiling once, then running [llength $cpu_all_tests] benchmarks."
foreach cpu_test_file $cpu_all_tests {
    incr cpu_test_index
    puts [format {[%d/%d] Running %s} $cpu_test_index [llength $cpu_all_tests] $cpu_test_file]
    set cpu_last_status FAIL
    set cpu_last_cycles -
    if {$cpu_test_index == 1} {
        do Five_Stage_CPU.do $cpu_test_file
    } else {
        do Five_Stage_CPU.do $cpu_test_file reuse
    }
    switch -- $cpu_last_status {
        PASS {incr cpu_pass_count}
        UNVERIFIED {incr cpu_unverified_count}
        default {incr cpu_fail_count}
    }
    set cpu_summary [open [file join results five_stage_summary.txt] a]
    puts $cpu_summary "$cpu_test_file\t$cpu_last_status\t$cpu_last_cycles"
    close $cpu_summary
    puts [format {[%d/%d] %s: %s (%s cycles)} $cpu_test_index [llength $cpu_all_tests] $cpu_test_file $cpu_last_status $cpu_last_cycles]
}
set cpu_summary_line "Total [llength $cpu_all_tests]: PASS=$cpu_pass_count FAIL=$cpu_fail_count UNVERIFIED=$cpu_unverified_count"
set cpu_summary [open [file join results five_stage_summary.txt] a]
puts $cpu_summary $cpu_summary_line
close $cpu_summary
puts $cpu_summary_line
puts "Logs, waveforms, and summary: [file normalize results]"
