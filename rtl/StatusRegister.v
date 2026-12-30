module StatusRegister(
    input Z, C, V, N, Reset, CLK, Load,
    output z, c, v, n

);

Register1Bit A0(
.D(Z),
.Load(Load),
.CLK(CLK),
.Reset(Reset),
.Output(z)
);

Register1Bit A1(
.D(C),
.Load(Load),
.CLK(CLK),
.Reset(Reset),
.Output(c)
);

Register1Bit A2(
.D(V),
.Load(Load),
.CLK(CLK),
.Reset(Reset),
.Output(v)
);


Register1Bit A3(
.D(N),
.Load(Load),
.CLK(CLK),
.Reset(Reset),
.Output(n)
);

endmodule
