module mux2to1_fourbit(
	input wire[3:0] a,
	input wire[3:0] b,
	input wire sel,
	output wire[3:0] out
);
	assign out = {sel ? a[3] : b[3], sel ? a[2] : b[2], sel ? a[1] : b[1], sel ? a[0] : b[0]};
endmodule