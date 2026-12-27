module Register1Bit(
    input D, Load, CLK, Reset,
    output reg Output

);

//activates when positive edge if * upon change to input
always @(posedge CLK or posedge Reset) begin
    if(Reset) begin
    // Use nonblocking assignments (<=) for clocked logic
    // so registers use their previous values before updating.        Output <= 1'b0;
    end
    else if(Load) begin
        Output <= D;
    end
end


endmodule