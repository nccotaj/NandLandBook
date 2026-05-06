module LED_TOGGLE
(
    input i_CLK,
    input i_SW_1,
    output o_LED_1,
    output o_LED_2,
    output o_LED_3,
    output o_LED_4
);

reg r_LED_1 = 1'b0; //Register to hold the state of the LED
reg r_SW_1 = 1'b0; //Register to hold the previous state of the switch

always @(posedge i_CLK)
begin
    r_SW_1 <= i_SW_1; //Register i_SW_1 to r_SW_1 to know previous state of the switch

    if (i_SW_1 == 1'b0 && r_SW_1 == 1'b1) //Detecting the falling edge of the switch
    begin
        r_LED_1 <= ~r_LED_1; //Toggle the LED state
    end
end

assign o_LED_1 = r_LED_1;
assign o_LED_2 = 1'b0; //Unused LED, set to 0
assign o_LED_3 = 1'b0; //Unused LED, set to 0
assign o_LED_4 = 1'b0; //Unused LED, set to 0

endmodule