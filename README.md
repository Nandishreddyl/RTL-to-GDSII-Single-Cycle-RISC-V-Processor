# RTL-to-GDSII Implementation of a 32-bit Single-Cycle RISC-V Processor

<p align="center">

**Designed and Implemented by:**  
**Nandish Reddy L**

Bachelor of Technology (Electronics and Communication Engineering)

</p>

---

# Table of Contents

1. Project Overview
2. Objectives
3. RISC-V Architecture
4. Processor Features
5. Supported Instructions
6. Processor Datapath
7. Project Directory Structure
8. RTL Modules Description
9. Instruction Execution Flow
10. Simulation and Verification
11. RTL to GDSII Design Flow
12. Tools Used
13. Results
14. Learning Outcomes
15. Future Enhancements
16. Author

---

# Project Overview

This project presents the complete RTL design and RTL-to-GDSII implementation of a **32-bit Single-Cycle RISC-V Processor** developed using **Verilog HDL**.

The processor follows the **RV32I Base Integer Instruction Set Architecture (ISA)** and was designed from scratch to understand every stage of processor development before moving towards a pipelined architecture.

Unlike simply writing RTL code, this project demonstrates the complete VLSI design flow starting from:

- RTL Design
- Functional Verification
- Logic Synthesis
- Physical Design
- Floorplanning
- Placement
- Clock Tree Synthesis
- Routing
- Timing Analysis
- GDSII Generation

using completely **open-source ASIC design tools**.

The primary objective of this project is to understand how a processor designed in Verilog is finally converted into an ASIC layout ready for fabrication.

---

# Objectives

The major objectives of this project are:

- Design a 32-bit Single-Cycle RISC-V Processor
- Understand processor datapath architecture
- Implement instruction execution using Verilog
- Verify every module independently
- Integrate complete CPU
- Simulate processor functionality
- Perform RTL-to-GDSII implementation
- Analyze timing, area and power
- Prepare foundation for Pipeline Processor implementation

---

# RISC-V Architecture

The processor follows the standard **RV32I Instruction Set**.

Architecture Specifications:

| Parameter | Value |
|-----------|--------|
| ISA | RV32I |
| Data Width | 32-bit |
| Register Width | 32-bit |
| General Purpose Registers | 32 |
| Register x0 | Hardwired to Zero |
| Instruction Width | 32-bit |
| Architecture Type | Single Cycle |
| Endianness | Little Endian |

---

# Processor Features

✔ 32-bit Processor

✔ Single Clock Cycle Execution

✔ Harvard Architecture

✔ Register File with 32 Registers

✔ Separate Instruction Memory

✔ Separate Data Memory

✔ Immediate Generation

✔ ALU Control Unit

✔ Control Unit

✔ Branch Logic

✔ Write Back Logic

✔ Modular RTL Design

✔ Complete RTL-to-GDSII Flow

---

# Supported Instructions

## Arithmetic Instructions

- ADD
- SUB

---

## Logical Instructions

- AND
- OR
- XOR

---

## Immediate Instructions

- ADDI

---

## Branch Instructions

(Currently under development)

- BEQ
- BNE

---

## Load/Store Instructions

(Currently under development)

- LW
- SW

---

# Processor Datapath

The processor consists of the following functional blocks:

```
                   +----------------+
                   | Program Counter|
                   +-------+--------+
                           |
                           |
                +----------v----------+
                | Instruction Memory  |
                +----------+----------+
                           |
                  Instruction Decode
                           |
      +--------------------+--------------------+
      |                                         |
      |                                  Immediate Generator
      |                                         |
      |                                         |
+-----v------+                           +------v------+
| Register   |                           | Control Unit|
| File       |                           +-------------+
+-----+------+
      |
      |
+-----v------+
|     ALU    |
+-----+------+
      |
      |
+-----v------+
| Data Memory|
+-----+------+
      |
      |
+-----v------+
| Write Back |
+------------+
```

---

# Project Directory Structure

```
RTL-to-GDSII-Single-Cycle-RISC-V-Processor

│
├── rtl/
│   ├── alu.v
│   ├── control_unit.v
│   ├── register_file.v
│   ├── instruction_memory.v
│   ├── instruction_decoder.v
│   ├── immediate_generator.v
│   ├── data_memory.v
│   ├── pc.v
│   ├── write_back.v
│   ├── cpu_top.v
│
├── tb/
│   ├── Testbenches
│
├── synth/
│   ├── Yosys scripts
│
├── constraint/
│
├── CA_notes/
│
└── README.md
```

---

# RTL Modules Description

## Program Counter (PC)

Responsible for storing the address of the current instruction.

Functions:

- Holds current instruction address
- Updates PC every clock cycle
- Supports sequential instruction execution

---

## Instruction Memory

Stores machine instructions.

Functions:

- Receives PC
- Returns 32-bit instruction
- Read-only memory

---

## Instruction Decoder

Extracts instruction fields.

Outputs:

- Opcode
- rd
- rs1
- rs2
- funct3
- funct7

---

## Register File

Contains 32 General Purpose Registers.

Features:

- Two Read Ports
- One Write Port
- Register x0 permanently zero
- Synchronous write
- Combinational read

---

## Immediate Generator

Generates immediate values required by immediate instructions.

Supports:

- I-Type
- S-Type
- B-Type

---

## Control Unit

Generates all processor control signals.

Signals Generated:

- RegWrite
- ALUSrc
- MemRead
- MemWrite
- MemtoReg
- Branch
- ALUOp

---

## ALU Control

Converts instruction type into ALU operation.

Supports:

- ADD
- SUB
- AND
- OR
- XOR

---

## Arithmetic Logic Unit (ALU)

Performs arithmetic and logical operations.

Outputs:

- ALU Result
- Zero Flag

---

## Data Memory

Stores runtime data.

Supports:

- Read
- Write

---

## Write Back Unit

Writes execution results back into Register File.

Sources:

- ALU Result
- Memory Data

---

## CPU Top Module

Integrates all processor modules together.

Responsible for:

- Datapath connectivity
- Control signal routing
- Instruction execution

---

# Instruction Execution Flow

Each instruction completes within one clock cycle.

Execution stages include:

1. Fetch Instruction
2. Decode Instruction
3. Read Registers
4. Generate Immediate
5. Execute ALU Operation
6. Access Memory (if required)
7. Write Result Back
8. Update Program Counter

---

# Simulation and Verification

Each RTL module was individually verified using dedicated testbenches.

Modules Tested:

- ALU
- Program Counter
- Register File
- Instruction Decoder
- Immediate Generator
- Data Memory
- Control Unit
- CPU Top

Simulation Tools:

- Icarus Verilog
- GTKWave

Waveforms were analyzed to verify:

- Correct instruction decoding
- Register updates
- ALU operations
- Memory operations
- Control signals
- PC updates

---

# RTL to GDSII Design Flow

The processor was synthesized and implemented using an open-source ASIC flow.

Design Flow:

```
Verilog RTL
      │
      ▼
Functional Simulation
      │
      ▼
Logic Synthesis (Yosys)
      │
      ▼
Technology Mapping
      │
      ▼
Floorplanning
      │
      ▼
Placement
      │
      ▼
Clock Tree Synthesis
      │
      ▼
Routing
      │
      ▼
DRC / LVS Checks
      │
      ▼
Timing Analysis
      │
      ▼
GDSII Generation
```

---

# Tools Used

## RTL Design

- Verilog HDL
- Visual Studio Code

---

## Simulation

- Icarus Verilog
- GTKWave

---

## Logic Synthesis

- Yosys

---

## Physical Design

- OpenLane
- OpenROAD

---

## Layout Viewer

- Magic VLSI
- KLayout

---

## PDK

- Sky130 PDK

---

# Results

Successfully achieved:

✔ Functional RTL Design

✔ Individual Module Verification

✔ CPU Integration

✔ Functional Simulation

✔ Logic Synthesis

✔ RTL-to-GDSII Flow

✔ Layout Generation

✔ Timing Analysis

This project provides a complete understanding of processor implementation from HDL design to physical layout.

---

# Learning Outcomes

Through this project, the following concepts were learned:

- Computer Architecture
- RISC-V ISA
- Processor Datapath Design
- Verilog RTL Design
- Functional Verification
- ASIC Design Flow
- Logic Synthesis
- Timing Analysis
- Physical Design
- Open-source VLSI Tools

---

# Future Enhancements

The following improvements are planned:

- Complete RV32I Instruction Set
- Load and Store Instructions
- Branch Prediction
- Jump Instructions
- Hazard Detection
- Data Forwarding
- Five Stage Pipeline Processor
- Cache Memory
- Performance Counters
- FPGA Implementation
- Custom RISC-V Extensions

---

# Author

**Nandish Reddy L**

Bachelor of Technology

Electronics and Communication Engineering

**Areas of Interest**

- Digital VLSI
- ASIC Design
- Processor Design
- RTL Design
- Computer Architecture
- RISC-V
- Physical Design

---

# Acknowledgements

This project was developed as part of my learning journey in Digital VLSI and Computer Architecture. It served as the foundation for implementing more advanced processor architectures such as pipelined RISC-V processors and custom ISA extensions.

---
