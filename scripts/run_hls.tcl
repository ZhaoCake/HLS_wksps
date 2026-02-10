# Basic Vitis HLS TCL flow (no GUI)

set project_name "hls_prj"
set solution_name "sol1"
set top_name "top"
set part_name "xc7a50tfgg484-2"
set clk_period_ns 20
set array_depth 16

# Create project
if {[file exists $project_name]} {
    file delete -force $project_name
}

open_project $project_name
set_top $top_name
add_files src/top.cpp
add_files -tb tb/top_tb.cpp

open_solution $solution_name
set_part $part_name
create_clock -period $clk_period_ns -name default

# Set pointer port depths to match the testbench length.
set_directive_interface -mode ap_memory -depth $array_depth "top" a
set_directive_interface -mode ap_memory -depth $array_depth "top" b
set_directive_interface -mode ap_memory -depth $array_depth "top" c

# Run C simulation
csim_design

# Optional steps (uncomment when needed)
csynth_design
cosim_design
export_design -format ip_catalog

exit
