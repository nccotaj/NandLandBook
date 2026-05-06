module RAM_2port #(parameter WIDTH = 8, DEPTH = 256)
(
    //Write Port
    input i_W_CLK,
    input i_W_DV,
    input [$clog2(DEPTH)-1:0] i_W_ADDR,
    input [WIDTH-1:0] i_W_DATA,

    //Read Port
    input i_R_CLK,
    input i_R_EN,
    input [$clog2(DEPTH)-1:0] i_R_ADDR,
    output reg o_R_DV,
    output reg [WIDTH-1:0] o_R_DATA
);

reg [WIDTH-1:0] r_Mem [DEPTH-1:0];

//Write Logic
always @ (posedge i_W_CLK)
begin
    if (i_W_DV)
    begin
        r_Mem[i_W_ADDR] <= i_W_DATA; 
    end
end

//Read Logic
always @(posedge i_R_CLK)
begin
    o_R_DATA <= r_Mem[i_R_ADDR];
    o_R_DV <= i_R_EN;
end

endmodule