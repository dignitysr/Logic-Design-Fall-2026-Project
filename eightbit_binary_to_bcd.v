module eightbit_binary_to_bcd (
	input wire[7:0] in,
	output wire[7:0] out
);
	wire[15:0] shared;
	assign shared = {8'b0000_0000, in};
	
	wire[15:0] res1, res2, res3, res4, res5, res6, res7, res_final;
	binary_to_bcd_step bcd1(.in(shared), .out(res1));
	binary_to_bcd_step bcd2(.in(res1), .out(res2));
	binary_to_bcd_step bcd3(.in(res2), .out(res3));
	binary_to_bcd_step bcd4(.in(res3), .out(res4));
	binary_to_bcd_step bcd5(.in(res4), .out(res5));
	binary_to_bcd_step bcd6(.in(res5), .out(res6));
	binary_to_bcd_step bcd7(.in(res6), .out(res7));
	binary_to_bcd_step bcd8(.in(res7), .out(res_final));

	assign out = res_final[15:8];
endmodule