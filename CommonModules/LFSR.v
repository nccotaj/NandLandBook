module LFSR #(parameter SEED = 3'b001)  //3bit lsfr
(
    input i_CLK,
    input i_EN, //Enable signal to control when the LSFR should shift
    //input i_RST,
    output o_LFSR_Out
);

reg [2:0] r_LFSR = SEED; //Register to hold the state of the LSFR
wire XNOR_out; //wire to hold the output of the XNOR gate
always @(posedge i_CLK)
begin
    if(i_EN)
        r_LFSR <= {r_LFSR[1:0], XNOR_out}; //Shift the bits to the left and load the output of the XNOR gate into the right most bit
end

assign XNOR_out = r_LFSR[2] ^~ r_LFSR[1]; //XNOR gate output is the XOR of bits 2 and 1
assign o_LFSR_Out = r_LFSR[2]; //Output the rightmost bit of the LSFR

endmodule