# FPGA-Based CNN Accelerator Using Approximate Computing

This repository contains the Vivado project and RTL sources for a CNN accelerator implemented on FPGA, based on the supplied thesis project archive.

## Project contents

- `project_approximate_cnn.xpr` — Vivado project file
- `project_approximate_cnn.srcs/` — design sources, IP configuration, memory initialization files, constraints, and simulation sources
- `project_approximate_cnn.srcs/sim_1/new/TB_CNN.v` — CNN testbench

## Main RTL modules

The source tree includes modules for the CNN datapath and supporting logic, including convolution layers, max-pooling, ReLU, fully connected logic, nodes, counters, memory/weight modules, and approximate arithmetic modules.

## Toolchain

- Xilinx Vivado **2017.4** (project metadata)
- Target FPGA part recorded in the project: `xc7vx550tffg1927-3`
- HDL: Verilog, with generated IP support files

## Repository notes

Generated run results, local caches, and machine-specific workspace files are intentionally excluded. The original RTL, project configuration, IP configuration, memory initialization files, and simulation source files are retained.

The project has been packaged from the supplied archive. It has not yet been opened, synthesized, or simulated in Vivado as part of this packaging step; please verify it in the target Vivado environment.

## Research context

The project is associated with research on CNN hardware acceleration and approximate computing. Detailed architecture descriptions, evaluation methodology, and measured results should be added after cross-checking them against the thesis and verified reports.
