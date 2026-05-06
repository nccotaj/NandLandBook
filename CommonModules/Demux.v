module One_Four_DEMUX
(
    input i_S1,
    input i_S0,
    input i_D,
    output o_out0,
    output o_out1,
    output o_out2,
    output o_out3
);

assign o_out0 = !i_S1 && !i_S0 ? i_D : 1'b0; //If S1 and S0 are both 0, output D, else output 0
assign o_out1 = !i_S1 && i_S0 ? i_D : 1'b0; //If S1 is 0 and S0 is 1, output D, else output 0
assign o_out2 = i_S1 && !i_S0 ? i_D : 1'b0; //If S1 is 1 and S0 is 0, output D, else output 0
assign o_out3 = i_S1 && i_S0 ? i_D : 1'b0; //If S1 and S0 are both 1, output D, else output 0

endmodule