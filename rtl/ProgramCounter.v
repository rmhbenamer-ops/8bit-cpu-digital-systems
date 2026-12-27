module ProgramCounter(

    input Cin, Load, Reset, CLK, Jump,
    input [7:0] JA,
    output [7:0] Add

);

wire [7:0] R0, const;
reg [7:0] R1;

assign const = 8'b00000001;

Adder8Bit A0(
.A(const),
.B(Add),
.Cin(Cin),
.Sum(R0),
.Cout()
);

always @(*) begin
    case(Jump)
        1'b0: R1 = R0;
        1'b1: R1 = JA;
        default: R1 = R0;
    endcase
end

Register8Bit A1(
.D(R1),
.CLK(CLK),
.Load(Load),
.Reset(Reset),
.Output(Add)
);


endmodule