module CPU(
    input CLK, Reset,
    output Halted
);

wire [7:0] PC;
wire [15:0] Instruction;
wire [15:0] IR;
wire [3:0] OP;
wire [1:0] RO, RT, DR;
wire [7:0] Immediate;
wire [7:0] A, B;
wire [7:0] Result;
wire ALU_Z, ALU_C, ALU_V, ALU_N;
wire Z, C, V, N;
wire [7:0] ReadData;
reg [7:0] WriteData;
wire [2:0] ALUOP;
wire [1:0] WB_SEL;
wire RegWE, MemWE, FlagsWE;
wire PC_EN, PC_JUMP, IR_LOAD;

ProgramCounter A0(
    .Cin(1'b0),
    .Load(PC_EN),
    .Reset(Reset),
    .CLK(CLK),
    .Jump(PC_JUMP),
    .JA(Immediate),
    .Add(PC)
);

InstructionROM A1(
    .Address(PC),
    .Instruction(Instruction)
);

InstructionRegister A2(
    .Load(IR_LOAD),
    .Reset(Reset),
    .CLK(CLK),
    .D(Instruction),
    .Q(IR),
    .Immediate(Immediate),
    .RO(RO),
    .RT(RT),
    .DR(DR),
    .OP(OP),
    .RB()
);

RegisterFile A3(
    .EW(RegWE),
    .CLK(CLK),
    .Reset(Reset),
    .WA(DR),
    .RAA(RO),
    .RAB(RT),
    .WD(WriteData),
    .A(A),
    .B(B)
);

ALU8Bit A4(
    .A(A),
    .B(B),
    .OP(ALUOP),
    .Result(Result),
    .Z(ALU_Z),
    .Carry(ALU_C),
    .Overflow(ALU_V),
    .N(ALU_N)
);

StatusRegister A5(
    .Z(ALU_Z),
    .C(ALU_C),
    .V(ALU_V),
    .N(ALU_N),
    .Reset(Reset),
    .CLK(CLK),
    .Load(FlagsWE),
    .z(Z),
    .c(C),
    .v(V),
    .n(N)
);

DataRAM A6(
    .Address(Immediate),
    .WriteData(A),
    .WE(MemWE),
    .CLK(CLK),
    .ReadData(ReadData)
);

ControlUnit A7(
    .OP(OP),
    .Z(Z),
    .CLK(CLK),
    .Reset(Reset),
    .ALUOP(ALUOP),
    .WB_SEL(WB_SEL),
    .RegWE(RegWE),
    .MemWE(MemWE),
    .FlagsWE(FlagsWE),
    .PC_EN(PC_EN),
    .PC_JUMP(PC_JUMP),
    .IR_LOAD(IR_LOAD),
    .Halted(Halted)
);

always @(*) begin
    case(WB_SEL)
        2'b00: WriteData = Result;
        2'b01: WriteData = Immediate;
        2'b10: WriteData = ReadData;
        default: WriteData = 8'b0;
    endcase
end

endmodule