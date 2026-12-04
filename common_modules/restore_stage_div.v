module restore_stage_div (
	input wire[3:0] p_in,
	input wire[3:0] q_in,
	input wire[3:0] inv_mag_b,
	output wire[3:0] p_out,
	output wire[3:0] q_out
);
	wire[3:0] shifted = {p_in[2:0], q_in[3]};
	wire[3:0] diff;
	wire cout;
	
	fourbit_adder sub (
		.a   (shifted),
		.b   (inv_mag_b),
		.cin (1'b1),
		.sum (diff),
		.cout(cout)
	);
	
	wire fit = p_in[3] | cout;
	
	mux2to1_fourbit p_mux (
		.a  (diff),
		.b  (shifted),
		.sel(fit),
		.out(p_out)
	);
	
	assign q_out = {q_in[2:0], fit};
endmodule