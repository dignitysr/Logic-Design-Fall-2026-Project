module fourbit_negator (
    input wire[3:0] a,
    input wire sign,
    output wire[3:0] out
);
   wire[3:0] xor_a = a ^ {4{sign}};
   wire cout;

   fourbit_adder fa (
       .a(xor_a),
       .b(4'b0000),
       .cin(sign),
       .sum(out),
       .cout(cout)
   );
endmodule