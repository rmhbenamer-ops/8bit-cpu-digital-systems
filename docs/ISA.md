# 8-bit CPU — Instruction Set Architecture (ISA)

## 1. Architecture Overview


* Data width -> 8 bits_
*  Instruction width ->  16 bits
*  Opcode width = 4 bits
*  General-purpose registers = 4
*  Program counter = 8 bits
*  Instruction register = 16 bits
*  Instruction ROM = 256 x 16 bits
*  Data RAM = 256 x 8 bits
*  Status flags = Z, N, C, V

## 2. Register Locations

| Register | Binary Address |
|---|---|
| R0 | 00 |
| R1 | 01 |
| R2 | 10 |
| R3 | 11 |

All registers are readable/writable.

## 3. Instruction Set

| Hex | Opcode | Instruction | Description |
|---|---|---|---|
| 0 | 0000 | ADD | Rd = Rs1 + Rs2 |
| 1 | 0001 | SUB | Rd = Rs1 - Rs2 |
| 2 | 0010 | AND | Bitwise AND |
| 3 | 0011 | OR | Bitwise OR |
| 4 | 0100 | XOR | Bitwise XOR |
| 5 | 0101 | NOT | Rd = NOT Rs1 |
| 6 | 0110 | SHL | Logical left shift by 1 |
| 7 | 0111 | SHR | Logical right shift by 1 |
| 8 | 1000 | LDI | Rd = Immediate |
| 9 | 1001 | LD | Rd = RAM[Address] |
| A | 1010 | ST | RAM[Address] = Rs1 |
| B | 1011 | JMP | Unconditional jump |
| C | 1100 | JZ | Jump if Z = 1 |
| D | 1101 | JNZ | Jump if Z = 0 |
| E | 1110 | NOP | No operation |
| F | 1111 | HALT | Stop execution |

## 4. Instruction Formats

### 4.1 Register Format

Used by ADD, SUB, AND, OR, XOR, NOT, SHL and SHR.

| Bits | Field | Width |
|---|---|---|
| 15-12 | Opcode | 4 |
| 11-10 | Rd | 2 |
| 9-8 | Rs1 | 2 |
| 7-6 | Rs2 | 2 |
| 5-0 | Reserved | 6 |

    [Opcode][Rd][Rs1][Rs2][Reserved]
       4     2    2    2       6

Example:

    SHL R2, R0, R1

Binary:

    0110 10 00 01 000000

Hexadecimal:

    0110 1000 0100 0000

    6840

NOT, SHL and SHR ignore Rs2 (only one input).

### 4.2 Immediate and Load Format

Used by LDI and LD.

| Bits | Field | Width |
|---|---|---|
| 15-12 | Opcode | 4 |
| 11-10 | Rd | 2 |
| 9-8 | Reserved | 2 |
| 7-0 | Immediate/Address | 8 |

    [Opcode][Rd][Reserved][Immediate]
       4     2      2          8

Example:

    LDI R1, 25

Binary:

    1000 01 00 00011001

Hexadecimal:

    1000 0100 0001 1001

    8419

LDI copies directly from immediate to register,
LD copies from memory location in RAM associated with value in immediate.
Reserved always 00, no need for a source register.

### 4.3 Store Format

Used by ST.

| Bits | Field | Width |
|---|---|---|
| 15-12 | Opcode | 4 |
| 11-10 | Reserved | 2 |
| 9-8 | Rs1 | 2 |
| 7-0 | Address | 8 |

    [Opcode][Reserved][Rs1][Address]
        4       2       2      8

Example:

    ST R2, 50

Binary:

    1010 00 10 00110010

Hexadecimal:

    1010 0010 0011 0010

    A232

ST reads from Rs1 and writes to the memory address provided in RAM. 
Reserved always 00, no need for a source register.

### 4.4 Jump Format

Used by JMP, JZ and JNZ.

| Bits | Field | Width |
|---|---|---|
| 15-12 | Opcode | 4 |
| 11-8 | Reserved | 4 |
| 7-0 | Jump Address | 8 |

    [Opcode][Reserved][Jump Address]
        4       4           8

Example:

    JNZ 10

Binary:

    1101 0000 00001010

Hexadecimal:

    1101 0000 0000 1010

    D00A

JMP addr, sets Jump to 1 forcing Jump address to load.
JZ addr, checks if Z flag is 1, sets Jump to 1.
JNZ addr, sets Jump to 1 if Z is 0.
Reserved always 0000, ignored during a jump.

### 4.5 No-Operand Format

Used by NOP and HALT.

| Bits | Field | Width |
|---|---|---|
| 15-12 | Opcode | 4 |
| 11-0 | Reserved | 12 |

    [Opcode][Reserved]
        4       12           

    Example:
    
        NOP 
    
    Binary:
    
        1111 0000 00000000
    
    Hexadecimal:
    
        1111 0000 0000 0000
    
        E000

All reserved bits are encoded as zero.
Only the Operand is the control instructions. 

## 5. ALU Operations

The three opcode bits directly select
the ALU operations are 0 through 7.

| ALU_OP | Operation |
|---|---|
| 000 | ADD |
| 001 | SUB |
| 010 | AND |
| 011 | OR |
| 100 | XOR |
| 101 | NOT |
| 110 | SHL |
| 111 | SHR |

Arithmetic results wrap around modulo 256.

## 6. Status Flags

| Flag | Name | Description |
|---|---|---|
| Z | Zero = Result equals zero |
| N | Negative = Result bit 7 equals 1 |
| C | Carry =  Carry out, no borrow, or shifted-out bit |
| V | Overflow = Signed arithmetic overflow |

Carry flag behaviour:

- ADD: Carry out of the most significant bit.
- SUB: 1 indicates no unsigned borrow.
- SHL: Original operand bit 7.
- SHR: Original operand bit 0.
- Logical operations: 0.

Overflow is calculated for ADD and SUB only.
For all other ALU operations, automatic zero.

Flag update rules:

- ALU instructions update all four flags.
- Memory, immediate, jump and NOP and HALT instructions preserve flags.
- RESET clears all flags.

## 7. Control Signals

## 8. Write-Back Multiplexer

## 9. Instruction Execution Cycle

## 10. Memory Architecture

### Instruction ROM
- 16-bit instruction words.
- Asynchronous reads.
- Read-only during CPU execution.

### Data RAM
- 8-bit data words.
- Asynchronous reads.
- Rising-edge-triggered writes.
- Write enable control.

## 11. Reset Behaviour

RESET performs the following operations:

- Clear the program counter, instruction register, 
general-purpose registers
- Clear status flag, halted state.

Instruction ROM and data RAM contents are preserved.

## 12. Example Programs

### Addition and Memory Storage

### Countdown Loop

    
