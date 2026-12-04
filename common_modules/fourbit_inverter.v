module fourbit_inverter (
	input wire[3:0] a,
	output wire[3:0] b
);
	assign b = {~a[3], ~a[2], ~a[1], ~a[0]};
endmodule