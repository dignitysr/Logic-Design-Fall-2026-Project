module fourbit_subtractor (
	input wire[3:0] a,
	input wire[3:0] b,
	output wire[3:0] diff,
	output wire cout
);
	wire[3:0] inv_b;
	fourbit_inverter inv(
		.a(b), 
		.b(inv_b));
	fourbit_adder fa(
		.a(a), 
		.b(inv_b),
		.cin(1'b1), 
		.sum(diff), 
		.cout(cout));
endmodule