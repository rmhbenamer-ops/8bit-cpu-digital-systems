module ALU8Bit(
    input [7:0] A, B,
    input [2:0] OP,
    //reg for use inside an always
    output reg [7:0] Result,
    output Overflow, z, N,
    output reg Carry
);
wire [7:0] c1;
wire c2;

AdderSubtractor8Bit A0(
.A(A),
.B(B),
.Selector(OP[0]),
.Sum(c1),
.Cout(c2)
);

//reevaluate beginning upon input change
always @(*) begin
//based on selector
    case(OP)
        //3 bit binary
        3'b000: Result = c1;
        3'b001: Result = c1;
        3'b010: Result = A & B;
        3'b011: Result = A | B;
        3'b100: Result = A ^ B;
        3'b101: Result = ~ A;
        3'b110: Result = A << 1;
        3'b111: Result = A >> 1;
        //default case
        default: Result = 0;
        endcase
end

assign Z = (Result == 8'b00000000);
assign N = Result[7];

always @(*) begin
    case (OP)
        3'b000, 3'b001: Carry = c2;
        3'b110: Carry = A[7];
        3'b111: Carry = A[0];
        default: Carry = 1'b0;
    endcase
end
assign Overflow = ~(A[7] ^ B[7] ^ OP[0]) & (A[7] ^ Result[7]) & ~OP[2] & ~OP[1];


endmodule;