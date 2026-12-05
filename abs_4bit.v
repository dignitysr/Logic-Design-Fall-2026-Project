module abs_4bit (
    input  [3:0] in,
    output [3:0] out
);

    wire sign;
    wire [3:0] x;
    wire c1, c2, c3, c4;

    assign sign = in[3];

    xor g_x0 (x[0], in[0], sign);
    xor g_x1 (x[1], in[1], sign);
    xor g_x2 (x[2], in[2], sign);
    xor g_x3 (x[3], in[3], sign);

    full_adder fa0 (.a(x[0]), .b(1'b0), .cin(sign), .sum(out[0]), .cout(c1));
    full_adder fa1 (.a(x[1]), .b(1'b0), .cin(c1),   .sum(out[1]), .cout(c2));
    full_adder fa2 (.a(x[2]), .b(1'b0), .cin(c2),   .sum(out[2]), .cout(c3));
    full_adder fa3 (.a(x[3]), .b(1'b0), .cin(c3),   .sum(out[3]), .cout(c4));

endmodule