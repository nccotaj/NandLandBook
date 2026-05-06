module AND_gate_project
(
    input i_SW_1,
    input i_SW_2,
    output o_LED_1
);
    assign o_LED_1 = i_SW_1 & i_SW_2 | ~i_SW_1;

endmodule 