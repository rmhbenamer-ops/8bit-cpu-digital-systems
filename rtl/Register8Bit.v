module Register8Bit(

    input [7:0] D,
    input Reset, Load, CLK,
    output [7:0] Output
);

Register1Bit A0(
.D(D[0]),
.Load(Load),
.Reset(Reset),
.CLK(CLK),
.Output(Output[0])
);

Register1Bit A1(
.D(D[1]),
.Load(Load),
.Reset(Reset),
.CLK(CLK),
.Output(Output[1])
);

Register1Bit A2(
.D(D[2]),
.Load(Load),
.Reset(Reset),
.CLK(CLK),
.Output(Output[2])
);

Register1Bit A3(
.D(D[3]),
.Load(Load),
.Reset(Reset),
.CLK(CLK),
.Output(Output[3])
);

Register1Bit A4(
.D(D[4]),
.Load(Load),
.Reset(Reset),
.CLK(CLK),
.Output(Output[4])
);

Register1Bit A5(
.D(D[5]),
.Load(Load),
.Reset(Reset),
.CLK(CLK),
.Output(Output[5])
);

Register1Bit A6(
.D(D[6]),
.Load(Load),
.Reset(Reset),
.CLK(CLK),
.Output(Output[6])
);

Register1Bit A7(
.D(D[7]),
.Load(Load),
.Reset(Reset),
.CLK(CLK),
.Output(Output[7])
);


endmodule