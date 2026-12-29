module ControlUnit(
    input [3:0] OP,
    input Z, CLK, Reset,

    output [2:0] ALUOP,
    output [1:0] WB_SEL,
    output RegWE, MemWE, FlagsWE,
    output PC_EN, PC_JUMP, IR_LOAD, Halted
);

wire ISALU, ADD, SUB, AND, OR, XOR, NOT;
wire SHL, SHR, LDI, LD, ST, JMP, JZ, JNZ, NOP, HALT;
wire FETCH, EXECUTE;

OpcodeDecoder A0(
.OP(OP),
.ISALU(ISALU),
.ADD(ADD),
.SUB(SUB),
.AND(AND),
.OR(OR),
.XOR(XOR),
.NOT(NOT),
.SHL(SHL),
.SHR(SHR),
.LDI(LDI),
.LD(LD),
.ST(ST),
.JMP(JMP),
.JZ(JZ),
.JNZ(JNZ),
.NOP(NOP),
.HALT(HALT),
.ALUOP(ALUOP)
);

ExecutionController A1(
.HaltIn(HALT),
.CLK(CLK),
.Reset(Reset),
.Fetch(FETCH),
.Execute(EXECUTE),
.Halted(Halted)
);


assign PC_JUMP = ((~Z &  JNZ) | (Z & JZ) | JMP) & EXECUTE;
assign PC_EN = FETCH | PC_JUMP;
assign IR_LOAD = FETCH;

assign RegWE = (ISALU | LDI | LD) & EXECUTE;
assign MemWE = ST & EXECUTE;
assign FlagsWE = ISALU & EXECUTE;

assign WB_SEL = {LD, LDI};

endmodule