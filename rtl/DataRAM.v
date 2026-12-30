module DataRAM(

    input [7:0] Address, WD,
    output [7:0] RD,
    input WE, CLK, Clear

);

reg [7:0] memory [0:255];

always @(posedge CLK) begin
    if (WE) begin
    //if enabled
        memory[Address] <= WD;
    end
end

assign RD = memory[Address];

endmodule