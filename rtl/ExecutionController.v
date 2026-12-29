module ExecutionController(
    input HaltIn, CLK, Reset,
    output Fetch, Execute, Halted
);

wire OutputOne, OutputTwo ;

Register1Bit A0(
.D(Fetch),
.Load(1'b1),
.CLK(CLK),
.Reset(Reset),
.Output(OutputOne)
);

Register1Bit A1(
.D((HaltIn & Execute) | OutputTwo),
.Load(1'b1),
.CLK(CLK),
.Reset(Reset),
.Output(OutputTwo)
);

assign Fetch = (~OutputOne & (~Reset & ~OutputTwo));
assign Execute = (OutputOne & (~Reset & ~OutputTwo));
assign Halted = OutputTwo;

endmodule