module ControlUnit(
    input [3:0] OP,
    input Z, CLK, Reset,

    output [2:0] ALUOP,
    output [1:0] WB_SEL,
    output RegWE, MemWE, FlagsWE,
    output PC_EN, PC_JUMP, IR_LOAD, HALTED
);

wire ISALU, ADD, SUB, AND, OR, XOR, NOT;
wire SHL, SHR, LDI, LD, ST, JMP, JZ, JNZ, NOP, HALT;
wire FETCH, EXECUTE, TAKEN;

OpcodeDecoder A0(
.OP(OP)
);

ExecutionController A1(


);


assign PC_JUMP = ((~Z &  JNZ) | (Z & JZ) | JMP) & EXECUTE;



endmodule