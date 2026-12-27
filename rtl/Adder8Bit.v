module Adder8Bit(
    //multibit [7:0] allows indexing
    input [7:0] A, B,
    input Cin,
    output Cout,
    output [7:0] Sum
);

wire c1, c2, c3, c4, c5, c6, c7;

FullAdder A0(
//use .PortName(ConnectedSignal) specifies port connection
.A(A[0]),
.B(B[0]),
.Cin(Cin),
.Sum(Sum[0]),
.Carry(c1)
);

FullAdder A1(
.A(A[1]),
.B(B[1]),
.Cin(c1),
.Sum(Sum[1]),
.Carry(c2)
);

FullAdder A2(
.A(A[2]),
.B(B[2]),
.Cin(c2),
.Sum(Sum[2]),
.Carry(c3)
);

FullAdder A3(
.A(A[3]),
.B(B[3]),
.Cin(c3),
.Sum(Sum[3]),
.Carry(c4)
);

FullAdder A4(
.A(A[4]),
.B(B[4]),
.Cin(c4),
.Sum(Sum[4]),
.Carry(c5)
);

FullAdder A5(
.A(A[5]),
.B(B[5]),
.Cin(c5),
.Sum(Sum[5]),
.Carry(c6)
);

FullAdder A6(
.A(A[6]),
.B(B[6]),
.Cin(c6),
.Sum(Sum[6]),
.Carry(c7)
);

FullAdder A7(
.A(A[7]),
.B(B[7]),
.Cin(c7),
.Sum(Sum[7]),
.Carry(Cout)
);


endmodule