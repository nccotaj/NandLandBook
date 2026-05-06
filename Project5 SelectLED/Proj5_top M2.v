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

localparam COUNT_LIMIT = 4194303; // same thing that the LFSR counts to before it toggles

wire w_Counter_Toggle; //Wire to hold the toggle signal from the counter

count_and_toggle #(.COUNT_LIMIT(COUNT_LIMIT)) Toggle_Counter
(.i_CLK(i_CLK),
.i_Enable(1'b1), //hardwares the conter enable to be always on 
.o_Toggle(w_Counter_Toggle)); //Connect the toggle output from the counter to the wire

One_Four_DEMUX Demux_Inst
(.i_S1(i_SW_1),
.i_S0(i_SW_2),
.i_D(w_Counter_Toggle), //Connect the counter toggle signal to the input of the demux
.o_out0(o_LED_1),
.o_out1(o_LED_2),
.o_out2(o_LED_3),
.o_out3(o_LED_4));

endmodule