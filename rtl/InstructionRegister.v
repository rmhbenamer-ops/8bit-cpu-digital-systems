module InstructionRegister(
    input Load, Reset, CLK,
    input [15:0] D,
    output [15:0] Q,
    output [7:0] Immediate,
    output [1:0] RO, RT, DR,
    output [3:0] OP,
    output [5:0] RB
);

wire [7:0] R0, R1, R2, R3;
assign R0 = D[7:0];
assign R1 = D[15:8];


Register8Bit A0(
.D(R1),
.CLK(CLK),
.Load(Load),
.Reset(Reset),
.Output(R2)
);

Register8Bit A1(
.D(R0),
.CLK(CLK),
.Load(Load),
.Reset(Reset),
.Output(R3)
);

assign Immediate = R3;
assign Q = {R2, R3};
assign RO = Q[9:8];
assign RT = Q[7:6];
assign DR = Q[11:10];
assign OP = Q[15:12];
assign RB = Q[5:0];

endmodule