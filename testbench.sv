module tb;

reg clk, reset, x;
wire y;

seq_detector uut (
    .clk(clk),
    .reset(reset),
    .x(x),
    .y(y)
);

always #5 clk = ~clk;

initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb);

    clk = 0;
    reset = 1;
    x = 0;

    #10 reset = 0;

    #10 x = 1;
    #10 x = 0;
    #10 x = 1;
    #10 x = 1;

    #20 $finish;
end

endmodule