# AHB-to-APB Bridge Design and Simulation

## Overview
This project focuses on the design and simulation of an AHB-to-APB Bridge using Verilog HDL. The bridge enables communication between the AMBA AHB (Advanced High-performance Bus) and APB (Advanced Peripheral Bus).

The design converts AHB transactions into APB transactions using an intermediate bridge controller.

## Objectives
- Design an AHB-to-APB Bridge using Verilog HDL.
- Implement the AHB slave interface.
- Develop an APB controller.
- Handle APB setup and access phases.
- Verify read and write transactions through simulation.

## Architecture

The design consists of three main modules:

1. **AHB Slave Interface:** Receives AHB transactions and captures address, control, and data signals.
2. **APB Controller:** Controls APB transactions and manages setup and access phases.
3. **Bridge Top Module:** Connects the AHB slave interface and APB controller.

## Tools Used
- Verilog HDL
- Xilinx Vivado
- Vivado Simulator

## Verification
The design is tested using a Verilog testbench.

Simulation scenarios include:
- AHB write transaction
- AHB read transaction
- APB setup phase
- APB access phase
- Address and data transfer checks

## Repository Structure
- `RTL/` – Verilog source files
- `Testbench/` – Simulation testbench
- `Simulation_Results/` – Simulation waveforms and results

## Author
**Khushi**  
Electronics and Communication Engineering  
Birla Institute of Technology, Mesra – Deoghar Campus
