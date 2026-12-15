# 8051 Processor Core

<p align="center">
  <strong>Verilog RTL Design | ASIC Implementation | Tiny Tapeout</strong>
</p>

<p align="center">
  An 8051-based processor core designed using Verilog HDL, exploring digital architecture and ASIC implementation through the Tiny Tapeout platform.
</p>

## Overview

This project focuses on the development of an 8051-based processor core using a modular RTL architecture. It integrates instruction fetching, decoding, operand handling, arithmetic and logic operations, memory access, and write-back operations.

The project explores the digital IC design process, from RTL development and functional verification to physical ASIC implementation.

![Project Documentation](docs/img.jpeg)

## Architecture

The processor consists of several interconnected functional modules:

| Module            | Function                                 |
| ----------------- | ---------------------------------------- |
| Instruction Fetch | Retrieves instructions from program ROM  |
| Decoder           | Decodes instructions                     |
| Operand Address   | Handles operand addressing               |
| Operand Receive   | Retrieves operand data                   |
| ALU               | Performs arithmetic and logic operations |
| RAM Controller    | Manages data memory access               |
| Write Back        | Updates execution results                |
| Program Counter   | Maintains instruction sequence           |
| ROM / RAM         | Program and data storage                 |

## Design Visualization

Explore the processor design through its physical layout and three-dimensional representation.

- [**View 3D Design →**](https://gds-viewer.tinytapeout.com/?model=https://rafiabhipraya5-arch.github.io/tt_undip_elektro_8051/tinytapeout.oas&pdk=sky130A)

## Simulation Results

The internal demonstration program executes a simple arithmetic operation:

[
5 + 3 = 8
]

The resulting value is stored in the accumulator (ACC) and exposed through the eight-bit Tiny Tapeout output interface (`uo_out`).

| Parameter       | Expected Value |
| --------------- | -------------- |
| Accumulator     | `0x08`         |
| Output          | `00001000`     |
| Clock Frequency | 10 MHz         |

## Pin Configuration

| Interface     | Description             |
| ------------- | ----------------------- |
| `ui_in[7:0]`  | User input              |
| `uo_out[7:0]` | Accumulator output      |
| `uio[7:0]`    | Bidirectional interface |
| `clk`         | System clock            |
| `rst_n`       | Active-low reset        |

## Technology Stack

- **HDL:** Verilog
- **Design Methodology:** RTL Design
- **Simulation:** Cocotb / Verilog Testbench
- **ASIC Flow:** LibreLane
- **Platform:** Tiny Tapeout

## Project Information

**Author:** M. Rafi Abhipraya
**Institution:** Universitas Diponegoro
**Project:** 8051 Processor Core
**Platform:** Tiny Tapeout

---

<p align="center">
  <sub>Digital IC Design | Verilog HDL | ASIC Development</sub>
</p>
