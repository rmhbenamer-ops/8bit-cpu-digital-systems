# Custom 8-bit CPU

## Overview
An 8-bit processor designed using Logisim and Verilog.

## Project Objectives 
- Design an 8-bit arithmetic logic unit (ALU).
- Implement registers and a program counter.
- Implement a memory and control.
- Verify hardware functionality using Vivado tests.

## Technologies
- Logisim Evolution
- Vivado
- Verilog
- GitHub

## Development Status
- [X] Full adder
- [X] 8-bit ripple carry adder
- [X] ALU
- [X] Registers
- [X] Program counter
- [X] Memory
- [X] Control unit
- [X] Verilog implementation
- [ ] Testing and verification

## 8-bit Ripple Carry Adder

- The adder consists of eight interconnected 1-bit
- full adders. Each carry output feeds into the
- next full adder.

- The circuit supports two 8-bit inputs, a carry
- input, an 8-bit sum and a carry output.

![8-bit Adder](images/8bit-adder.png)


## 8-bit Adder-Subtractor

- The circuit performs addition and subtraction
- using a shared ripple carry adder.
- A control signal conditionally inverts operand B
- using XOR gates and sets the carry input to
- implement two's complement subtraction.
![8-bit Adder-Subtractor](images/8bit-adder-subtractor.png)

## 8-bit ALU Operations

- The circuit performs addition, subtraction, AND, OR
- NOT, XOR, SHL and SHR operations.
- A multiplexer is used to select operations.
- using a shared ripple carry adder.
- Utilizes previously designed circuits. 
![8-bit ALU Operations](images/8Bit-ALU-operations.png)

### ALU Status Flags

The ALU generates four status flags:
- Zero result , N: Negative result (sign bit)
- C: Carry-out or shifted-out bit , V: Signed arithmetic overflow

![ALU Status Flags](images/8Bit-ALU-flags.png)

## 8-bit Register

The register is implemented using eight
D flip-flops and multiplexer feedback.

- 8-bit data storage
- Rising-edge-triggered clock
- Data retention when load is disabled

![1-bit Register](images/1bit-register.png)
-------------------------------------------
![8-bit Register](images/8bit-register.png)


## Register File

The CPU contains four general-purpose 8-bit
registers, providing 32 bits of register storage.

- Two independent asynchronous read ports
- One synchronous write port
- 2-to-4 decoder for register write selection
- Multiplexer-based register read selection

![Register File](images/register-file.png)


## Program Counter (PC)

The 8-bit program counter tracks the current
instruction memory address.

- Automatic address increment
- Address selection
- Address wraparound (+1)

![Program Counter](images/program-counter.png)

## Instruction Register (IR)

The 16-bit Instruction Register tracks the operation
Registers of interest, designated register and remaining bits.

- Automatic address increment
- Jump address selection
- Address wraparound (+1)

![Instruction Register](images/instruction-register.png)

## Memory Architecture

The processor uses a Harvard architecture with
separate instruction and data memory.

### ROM
- 16-bit instruction width
- Asynchronous instruction reads

### RAM
- 8-bit data width
- Synchronous writes
- Asynchronous reads

![Instruction ROM](images/instruction-ROM.png)

![Data RAM](images/data-RAM.png)

## Instruction Set Architecture (ISA)

The processor implements a custom 16-instruction ISA
supporting various operations and memory
access.

[Full ISA specification](docs/ISA.md)


## Status Flag Register

The processor stores status flags
using four 1-bit registers.

- Zero (Z)
- Negative (N)
- Carry (C)
- Overflow (V)

Features:
- Synchronous flag updates
- Shared load enable
- Flag preservation between ALU instructions

![Status Register](images/status-registers.png)

## Opcode Decoder

The opcode decoder translates a 4-bit opcode
into 16  instructions.

Features:
- 4-to-16 one-hot instruction decoding
- ALU instruction identification

![Opcode Decoder](images/opcode-decoder.png)

## Execution Controller

A finite state machine controls
the instruction execution cycle.

- Two-phase FETCH and EXECUTE operation
- Persistent HALT state
- Asynchronous reset

![Execution Controller](images/execution-controller.png)

## Control Unit

The control unit coordinates instruction execution.

Features:
- 16-instruction decoding
- Write control
- Operation selection
- Write-back source selection
- Status flag update control

![Control Unit](images/control-unit.png)


## CPU Integration and Verification

The custom 8-bit CPU was integrated and tested in Logisim.

### Components

- 8-bit data
- 16-bit instruction format
- Custom 16-instruction ISA
- Four general-purpose 8-bit registers
- Eight-operation ALU
- Zero, Negative, Carry and Overflow flags
- 256 × 16-bit instruction ROM
- 256 × 8-bit data RAM
- Two-phase fetch-execute finite state machine

### Program Verification

| Program | Expected Result | Status |
|---|---|---|
| Addition | 12 + 5 = 17, stored in RAM | Passed |
| Countdown | Count from 5 to 0 using conditional branching | Passed |

The processor successfully demonstrated all operations.

![Complete CPU](images/complete-CPU.png)

## RTL Architecture

The CPU's RTL architecture was elaborated using AMD Vivado.

![CPU RTL Schematic](docs/rtl-schematic.png)

## Verification and Testing

- **Logisim Testing:** Completed successfully.
- **Verilog Compilation and Elaboration:** Completed.
- **RTL Synthesis:** Completed using AMD Vivado.
- **Hardware Utilization:** [Utilization Report](docs/utilization.rpt).
- **RTL Simulation:** Pending due to an unresolved Vivado XSim startup issue. Testbenches implemented but not yet verified.
- **FPGA Deployment:** Not performed.
