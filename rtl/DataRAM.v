module DataRAM(

    input [7:0] Add, WD,
    output [7:0] RD,
    input WE, CLK, Clear

);

reg [7:0] memory [0:255];

always @(posedge CLK) begin
    if (WE) begin
    //if enabled
        memory[Address] <= WriteData;
    end
end

assign ReadData = memory[Address];

endmodule