module Debounce_Filter_TB();
reg r_CLK = 1'b0, r_Bouncy = 1'b0;
always #2 r_CLK <= ~r_CLK;

Debounce_Filter #(.DEBOUNCE_LIMIT(4)) UUT (
    .i_CLK(r_CLK),
    .i_Bouncy(r_Bouncy),
    .o_Debounced(w_Debounced)
);

initial begin
    $dumpfile("dump.vcd"); $dumpvars;

    repeat(3) @(posedge r_CLK);
    r_Bouncy <= 1'b1; //Toggle pin state of input

    @(posedge r_CLK);
    r_Bouncy <= 1'b0; //Simuluate glitch/bounce

    @(posedge r_CLK);
    r_Bouncy <= 1'b1; //Bounce goes away

    repeat(6) @(posedge r_CLK);
    $display("Test Complete");
    $finish;
end

endmodule