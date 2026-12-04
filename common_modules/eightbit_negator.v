module eightbit_negator (
    input wire[3:0] a,
    input wire sign,
    output wire[7:0] out
);
	wire[7:0] ext_a = {4'b0000, a};
   wire[7:0] xor_a = ext_a ^ {8{sign}};
   wire cout_low, cout_high;

   fourbit_adder fa_low (
       .a(xor_a[3:0]),
       .b(4'b0000),
       .cin(sign),
       .sum(out[3:0]),
       .cout(cout_low)
   );
   fourbit_adder fa_high (
       .a(xor_a[7:4]),
       .b(4'b0000),
       .cin(cout_low),
       .sum(out[7:4]),
       .cout(cout_high)
   );
endmodule