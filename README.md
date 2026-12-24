# Custom 8-bit CPU

## Overview
An 8-bit processor designed using Logisim and Verilog.

## Project Objectives 
- Design an 8-bit arithmetic logic unit (ALU).
- Implement registers and a program counter.
- Implement a memory and control.
- Verify hardware functionality using Vivado testbenches.

## Technologies
- Logisim Evolution
- Vivado
- Verilog
- GitHub

## Development Status
- [X] Full adder
- [X] 8-bit ripple carry adder
- [ ] ALU
- [ ] Registers
- [ ] Program counter
- [ ] Memory
- [ ] Control unit
- [ ] Verilog implementation
- [ ] Testing and verification
- 
## 8-bit Ripple Carry Adder

- The adder consists of eight interconnected 1-bit
- full adders. Each carry output feeds into the
- next full adder.

- The circuit supports two 8-bit inputs, a carry
- input, an 8-bit sum and a carry output.

![8-bit Adder](images/8bit-adder.png)