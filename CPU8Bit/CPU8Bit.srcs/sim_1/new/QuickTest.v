`timescale 1ns / 1ps

module QuickTest(
);

initial begin
    $display("SIMULATOR STARTED");
    #10;
    $display("SIMULATOR WORKS");
    $finish;
end

endmodule