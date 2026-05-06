module shiftreg_4b (
    input i_CLK,
    //input i_RST,
    input i_DatatoDelay,
    output o_DelayedData
);

reg[3:0] r_shiftreg; //Register to hold the state of the shift register

always @(posedge i_CLK)
    begin
        r_shiftreg[0] <= i_DatatoDelay; //load first flip-flop with the input data
        r_shiftreg[3:1] <= r_shiftreg[2:0]; //assign the output of each flip-flop to the input of the next flip-flop in the shift register
    end

    assign o_DelayedData = r_shiftreg[3]; //Output the delayed data from the last stage of the shift register

endmodule