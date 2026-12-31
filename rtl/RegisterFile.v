module RegisterFile(

       input EW, CLK, Reset,
       input [1:0] WA, RAA, RAB,
       input [7:0] WD,
       output reg [7:0] A, B,
       output [7:0] DebugR0,
       output [7:0] DebugR1,
       output [7:0] DebugR2,
       output [7:0] DebugR3

);

wire Load0, Load1, Load2, Load3;
wire [7:0] R0, R1, R2, R3;

assign Load0 = EW && (WA == 2'b00);
assign Load1 = EW && (WA == 2'b01);
assign Load2 = EW && (WA == 2'b10);
assign Load3 = EW && (WA == 2'b11);

Register8Bit Reg0(
    .D(WD),
    .Load(Load0),
    .CLK(CLK),
    .Reset(Reset),
    .Output(R0)
);

Register8Bit Reg1(
    .D(WD),
    .Load(Load1),
    .CLK(CLK),
    .Reset(Reset),
    .Output(R1)
);

Register8Bit Reg2(
    .D(WD),
    .Load(Load2),
    .CLK(CLK),
    .Reset(Reset),
    .Output(R2)
);

Register8Bit Reg3(
    .D(WD),
    .Load(Load3),
    .CLK(CLK),
    .Reset(Reset),
    .Output(R3)
);

always @(*) begin
    case (RAA)
        2'b00: A = R0;
        2'b01: A = R1;
        2'b10: A = R2;
        2'b11: A = R3;
        default: A = 8'b0;
    endcase
end

always @(*) begin
    case(RAB)
        2'b00: B = R0;
        2'b01: B = R1;
        2'b10: B = R2;
        2'b11: B = R3;
        default: B = 8'b0;
    endcase
end

assign DebugR0 = R0;
assign DebugR1 = R1;
assign DebugR2 = R2;
assign DebugR3 = R3;

endmodule
