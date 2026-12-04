module mux2to1_4bit (
    input  [3:0] in0,
    input  [3:0] in1,
    input        sel,
    output [3:0] out
);

    wire nsel;
    wire [3:0] w0, w1;

    not g_inv (nsel, sel);

   
    and a00 (w0[0], in0[0], nsel);
    and a01 (w1[0], in1[0], sel);
    or  o0  (out[0], w0[0], w1[0]);

    
    and a10 (w0[1], in0[1], nsel);
    and a11 (w1[1], in1[1], sel);
    or  o1  (out[1], w0[1], w1[1]);

    
    and a20 (w0[2], in0[2], nsel);
    and a21 (w1[2], in1[2], sel);
    or  o2  (out[2], w0[2], w1[2]);

    
    and a30 (w0[3], in0[3], nsel);
    and a31 (w1[3], in1[3], sel);
    or  o3  (out[3], w0[3], w1[3]);

endmodule