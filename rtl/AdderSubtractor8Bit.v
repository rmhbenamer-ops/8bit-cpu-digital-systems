module AdderSubtractor8Bit(
    input [7:0] A, B,
    input Selector,
    output [7:0] Sum,
    output Cout
);

wire [7:0] extended, modifiedB;
//Bit extender
assign extended = {8{Selector}};
assign modifiedB = B ^ extended;

Adder8Bit A0(
.A(A),
.B(modifiedB),
.Cin(Selector),
.Cout(Cout),
.Sum(Sum)

);

endmodule