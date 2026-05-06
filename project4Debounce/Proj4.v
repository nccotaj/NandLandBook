module Debounce_top 
(input i_CLK,
input i_SW_1,
output o_LED_1,
output o_LED_2,
output o_LED_3,
output o_LED_4
);

wire w_Debounced_SW; //Wire to hold the debounced switch signal

Debounce_Filter #(.DEBOUNCE_LIMIT(250000)) Debounce_Inst
(.i_CLK(i_CLK),
.i_Bouncy(i_SW_1),
.o_Debounced(w_Debounced_SW));

LED_TOGGLE LED_Toggle_Inst
(.i_CLK(i_CLK),
.i_SW_1(w_Debounced_SW),
.o_LED_1(o_LED_1),
.o_LED_2(o_LED_2),
.o_LED_3(o_LED_3),
.o_LED_4(o_LED_4));

endmodule