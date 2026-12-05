# 8-Bit Arithmetic Logic Unit (ALU) in Verilog

A foundational 8-bit combinational ALU implemented and verified in Verilog as a hands-on hardware fundamentals mini-project.

## Overview
- **Inputs:** `A` (8-bit), `B` (8-bit), `ALU_Sel` (3-bit operation selector)
- **Outputs:** `ALU_Out` (8-bit result), `CarryOut` (1-bit carry/borrow flag), `Zero` (1-bit flag set when `ALU_Out == 0`)
- **Simulation Environment:** Verified using Icarus Verilog (`iverilog` / `vvp`) on EDA Playground

## Supported Operations
| `ALU_Sel` | Operation | Description |
| :--- | :--- | :--- |
| `3'b000` | Addition | `A + B` with `CarryOut` overflow flag |
| `3'b001` | Subtraction | `A - B` with `CarryOut` borrow flag |
| `3'b010` | Bitwise AND | `A & B` |
| `3'b011` | Bitwise OR | `A | B` |
| `3'b100` | Bitwise XOR | `A ^ B` |
| `3'b101` | Logical Left Shift | `A << 1` |

## Files
- `design.sv` — Behavioral RTL implementation of the 8-bit ALU (`alu_8bit`)
- `testbench.sv` — Monitored testbench (`tb_alu_8bit`) covering addition, overflow, zero flag, bitwise logic, and shift operations
- `README.md` — Project documentation

## Simulation Output (Verified)
```text
Time | Sel |  A  |  B  | ALU_Out | Carry | Zero
   0 | 000 |  15 |  10 |    25   |   0   |  0
10000 | 000 | 250 |  10 |     4   |   1   |  0
20000 | 001 |  20 |  20 |     0   |   0   |  1
30000 | 010 | 202 | 172 |   136   |   0   |  0
40000 | 011 | 202 | 172 |   238   |   0   |  0
50000 | 100 | 202 | 172 |   102   |   0   |  0
60000 | 101 |   5 | 172 |    10   |   0   |  0
