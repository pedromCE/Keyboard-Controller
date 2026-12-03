module dec_7seg(
    input wire [3:0] i_hexDigit,
    output wire o_segment_a, 
    output wire o_segment_b, 
    output wire o_segment_c,
    output wire o_segment_d, 
    output wire o_segment_e, 
    output wire o_segment_f,
    output wire o_segment_g
);

wire [15:0] m;
wire x3;
wire x2;
wire x1;
wire x0;

assign x3 = i_hexDigit[3];
assign x2 = i_hexDigit[2];
assign x1 = i_hexDigit[1];
assign x0 = i_hexDigit[0];

assign m[0] = ~x3 & ~x2 & ~x1 & ~x0;
assign m[1] = ~x3 & ~x2 & ~x1 & x0;
assign m[2] = ~x3 & ~x2 & x1 & ~x0;
assign m[3] = ~x3 & ~x2 & x1 & x0;
assign m[4] = ~x3 & x2 & ~x1 & ~x0;
assign m[5] = ~x3 & x2 & ~x1 & x0;
assign m[6] = ~x3 & x2 & x1 & ~x0;
assign m[7] = ~x3 & x2 & x1 & x0;
assign m[8] = x3 & ~x2 & ~x1 & ~x0;
assign m[9] = x3 & ~x2 & ~x1 & x0;
assign m[10] = x3 & ~x2 & x1 & ~x0;
assign m[11] = x3 & ~x2 & x1 & x0;
assign m[12] = x3 & x2 & ~x1 & ~x0;
assign m[13] = x3 & x2 & ~x1 & x0;
assign m[14] = x3 & x2 & x1 & ~x0;
assign m[15] = x3 & x2 & x1 & x0;

assign o_segment_a = m[1] | m[4] | m[11] | m[13];
assign o_segment_b = m[5] | m[6] | m[11] | m[12] | m[14] | m[15];
assign o_segment_c = m[2] | m[12] | m[14] | m[15];
assign o_segment_d = m[1] | m[4] | m[7] | m[10] | m[15];
assign o_segment_e = m[1] | m[3] | m[4] | m[5] | m[7] | m[9];
assign o_segment_f = m[1] | m[2] | m[3] | m[7] | m[13];
assign o_segment_g = m[0] | m[1] | m[7] | m[12];

endmodule
