module mux4to1_8bit (
    input  [7:0] in0,
    input  [7:0] in1,
    input  [7:0] in2,
    input  [7:0] in3,
    input  [1:0] sel,
    output [7:0] out
);

    wire [3:0] low_01,  low_23;
    wire [3:0] high_01, high_23;

    mux2to1_fourbit m_low_01 (
        .b(in0[3:0]),
        .a(in1[3:0]),
        .sel(sel[0]),
        .out(low_01)
    );

    mux2to1_fourbit m_low_23 (
        .b(in2[3:0]),
        .a(in3[3:0]),
        .sel(sel[0]),
        .out(low_23)
    );

    mux2to1_fourbit m_low_out (
        .b(low_01),
        .a(low_23),
        .sel(sel[1]),
        .out(out[3:0])
    );

    mux2to1_fourbit m_high_01 (
        .b(in0[7:4]),
        .a(in1[7:4]),
        .sel(sel[0]),
        .out(high_01)
    );

    mux2to1_fourbit m_high_23 (
        .b(in2[7:4]),
        .a(in3[7:4]),
        .sel(sel[0]),
        .out(high_23)
    );

    mux2to1_fourbit m_high_out (
        .b(high_01),
        .a(high_23),
        .sel(sel[1]),
        .out(out[7:4])
    );

endmodule