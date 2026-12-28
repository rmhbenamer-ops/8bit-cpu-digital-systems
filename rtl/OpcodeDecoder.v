module OpcodeDecoder(

    input [3:0] OP,
    output ISALU, ADD, SUB, AND, OR, XOR, NOT, SHL, SHR, LDI, LD, ST, JMP, JZ, JNZ, NOP, HALT,
    output [2:0] ALUOP

);

wire [2:0] R0;
wire R1;
wire [3:0] R2;


assign R0 = OP[2:0];
assign R1 = OP[3];
assign R2 = OP;

assign ISALU = ~R1;
assign ALUOP = R0;

// Arithmetic and Logic
assign ADD = (R2 == 4'b0000);
assign SUB = (R2 == 4'b0001);
assign AND = (R2 == 4'b0010);
assign OR  = (R2 == 4'b0011);
assign XOR = (R2 == 4'b0100);
assign NOT = (R2 == 4'b0101);
assign SHL = (R2 == 4'b0110);
assign SHR = (R2 == 4'b0111);

// Memory and Immediate
assign LDI = (R2 == 4'b1000);
assign LD  = (R2 == 4'b1001);
assign ST  = (R2 == 4'b1010);

// Branching
assign JMP = (R2 == 4'b1011);
assign JZ  = (R2 == 4'b1100);
assign JNZ = (R2 == 4'b1101);

// CPU Control
assign NOP  = (R2 == 4'b1110);
assign HALT = (R2 == 4'b1111);

endmodule