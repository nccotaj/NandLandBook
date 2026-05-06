module Debounce_Filter #(parameter DEBOUNCE_LIMIT = 20) //Parameter to set the debounce limit
(
    input i_CLK,
    input i_Bouncy,
    output o_Debounced
);

reg [$clog2(DEBOUNCE_LIMIT)-1:0] r_Count = 0; //Register to count the number of clock cycles
reg r_State = 1'b0; //Register to hold the debounced state
always @(posedge i_CLK)
begin
    if (i_Bouncy != r_State && r_Count < DEBOUNCE_LIMIT-1) //If the input is different from the current state and count is less than debounce limit
    begin
        r_Count <= r_Count + 1; //Increment the count
    end
    else if (r_Count == DEBOUNCE_LIMIT-1) //If count has reached the debounce limit
    begin
        r_State <= i_Bouncy;
        r_Count <= 0;
    end
    else
    begin
        r_Count <= 0;
    end
end

assign o_Debounced = r_State; //Output the debounced state
endmodule

