module abs_8bit (
    input  [7:0] in,
    output [7:0] out
);

    wire sign;
    wire [7:0] x;
    wire c1, c2, c3, c4, c5, c6, c7, c8;

    assign sign = in[7];

    xor g_x0 (x[0], in[0], sign);
    xor g_x1 (x[1], in[1], sign);
    xor g_x2 (x[2], in[2], sign);
    xor g_x3 (x[3], in[3], sign);
    xor g_x4 (x[4], in[4], sign);
    xor g_x5 (x[5], in[5], sign);
    xor g_x6 (x[6], in[6], sign);
    xor g_x7 (x[7], in[7], sign);

    full_adder fa0 (.a(x[0]), .b(1'b0), .cin(sign), .sum(out[0]), .cout(c1));
    full_adder fa1 (.a(x[1]), .b(1'b0), .cin(c1),   .sum(out[1]), .cout(c2));
    full_adder fa2 (.a(x[2]), .b(1'b0), .cin(c2),   .sum(out[2]), .cout(c3));
    full_adder fa3 (.a(x[3]), .b(1'b0), .cin(c3),   .sum(out[3]), .cout(c4));
    full_adder fa4 (.a(x[4]), .b(1'b0), .cin(c4),   .sum(out[4]), .cout(c5));
    full_adder fa5 (.a(x[5]), .b(1'b0), .cin(c5),   .sum(out[5]), .cout(c6));
    full_adder fa6 (.a(x[6]), .b(1'b0), .cin(c6),   .sum(out[6]), .cout(c7));
    full_adder fa7 (.a(x[7]), .b(1'b0), .cin(c7),   .sum(out[7]), .cout(c8));

endmodule