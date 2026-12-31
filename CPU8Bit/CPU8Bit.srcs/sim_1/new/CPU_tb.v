`timescale 1ns / 1ps

module CPU_tb;

reg CLK;
reg Reset;
wire Halted;

CPU DUT(
    .CLK(CLK),
    .Reset(Reset),
    .Halted(Halted)
);

always #5 CLK = ~CLK;

initial begin
    CLK = 0;
    Reset = 1;

    #10;
    Reset = 0;

    wait(Halted == 1'b1);
    #10;

    $display("PC = %d", DUT.PC);
    $display("R0 = %d", DUT.A3.R0);
    $display("R1 = %d", DUT.A3.R1);
    $display("R2 = %d", DUT.A3.R2);
    $display("RAM[16] = %d", DUT.A6.memory[16]);

    if (DUT.A3.R0 === 8'd12 &&
        DUT.A3.R1 === 8'd5 &&
        DUT.A3.R2 === 8'd17 &&
        DUT.A6.memory[16] === 8'd17 &&
        DUT.PC === 8'd5)
        $display("TEST PASSED");
    else
        $display("TEST FAILED");

    $finish;
end

initial begin
    #1000;
    $display("TIMEOUT");
    $finish;
end

endmodule