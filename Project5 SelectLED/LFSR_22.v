module LFSR_22( //22-bit LSFR module
    input i_CLK,
    output [21:0] o_LFSR_Data, //Output the 22-bit data from the LSFR
    output o_LFSR_Done //Output signal to indicate when the LSFR has completed a full cycle

);

reg [21:0] r_LFSR;
wire w_XNOR;

always @(posedge i_CLK)
begin
    r_LFSR <= {r_LFSR[20:0],w_XNOR};
end

assign w_XNOR = r_LFSR[21] ^~ r_LFSR[20]; //XNOR gate output is the XOR of bits 21 and 20
assign o_LFSR_Done = (r_LFSR == 22'd0); //Done signal is high when the LSFR has completed a full cycle (when it returns to the initial state)
assign o_LFSR_Data = r_LFSR; //Output the current state of the LSFR

endmodule