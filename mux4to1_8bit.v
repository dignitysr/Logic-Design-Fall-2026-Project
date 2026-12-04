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

    mux2to1_4bit m_low_01  (.in0(in0[3:0]), .in1(in1[3:0]), .sel(sel[0]), .out(low_01));
    mux2to1_4bit m_low_23  (.in0(in2[3:0]), .in1(in3[3:0]), .sel(sel[0]), .out(low_23));
    mux2to1_4bit m_low_out (.in0(low_01),   .in1(low_23),   .sel(sel[1]), .out(out[3:0]));

    
    mux2to1_4bit m_high_01  (.in0(in0[7:4]), .in1(in1[7:4]), .sel(sel[0]), .out(high_01));
    mux2to1_4bit m_high_23  (.in0(in2[7:4]), .in1(in3[7:4]), .sel(sel[0]), .out(high_23));
    mux2to1_4bit m_high_out (.in0(high_01),  .in1(high_23),  .sel(sel[1]), .out(out[7:4]));

endmodule