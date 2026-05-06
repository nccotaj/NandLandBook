module Four_One_MUX
(
    input i_S1,
    input i_S0,
    input i_D0,
    input i_D1,
    input i_D2,
    input i_D3,
    output o_out
);

assign o_out = !i_S1 && !i_S0 ? i_D0 : //If S1 and S0 are both 0, output D0
               !i_S1 && i_S0 ? i_D1 : //If S1 is 0 and S0 is 1, output D1
               i_S1 && !i_S0 ? i_D2 : i_D3; //If S1 is 1 and S0 is 0, output D2, else output D3
endmodule
