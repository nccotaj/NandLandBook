module project5_top
(
    input i_CLK,
    input i_SW_1,
    input i_SW_2,
    output o_LED_1,
    output o_LED_2,
    output o_LED_3,
    output o_LED_4
);

reg r_LFSR_toggle = 1'b0; //Register to hold the state of the LFSR toggle
wire w_LFSR_Done ; //Wire to hold the done signal/output from the LFSR

LFSR_22 LFSR_Inst
(.i_CLK(i_CLK),
.o_LFSR_Data(), //Not using the data output from the LFSR in this project
.o_LFSR_Done(w_LFSR_Done)); //Connect the done signal from the LFSR to the wire
always @(posedge i_CLK)
begin
    if (w_LFSR_Done)
        r_LFSR_toggle <= !r_LFSR_toggle;
end

One_Four_DEMUX Demux_Inst
(.i_S1(i_SW_1),
.i_S0(i_SW_2),
.i_D(r_LFSR_toggle), //Connect the LFSR toggle signal to the input of the demux
.o_out0(o_LED_1),
.o_out1(o_LED_2),
.o_out2(o_LED_3),
.o_out3(o_LED_4));

endmodule