module InstructionROM(
    input [7:0] Address,
    output [15:0] Instruction
);

reg [15:0] memory [0:255];

initial begin
//reads machine-code file
    $readmemh("addition.mem", memory);
end

assign Instruction = memory[Address];

endmodule