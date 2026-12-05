module binary_to_bcd_step (
	input wire[15:0] in,
	output wire[15:0] out
);

	wire[7:0] bcd;
	assign bcd = in[15:8];
	
	wire[7:0] binary;
	assign binary = in[7:0];

	wire gt1;
	wire eq1;
	wire lt1;

	fourbit_comparator fc1(.a(bcd[7:4]), .b(4'b0101), .gt(gt1), .eq(eq1), .lt(lt1));
	
	wire res1;
	wire[3:0] output1;
	assign res1 = gt1 | eq1;
	
	wire[3:0] bcd_plus_3_1;
	wire cout1;
	
	fourbit_adder fa1(.a(bcd[7:4]), .b(4'b0011), .cin(1'b0), .sum(bcd_plus_3_1), .cout(cout1));
	mux2to1_fourbit mux1(.a(bcd_plus_3_1), .b(bcd[7:4]), .sel(res1), .out(output1));
	
	wire[3:0] bcd_7_4 = output1;
	
	wire gt2;
	wire eq2;
	wire lt2;
	
	fourbit_comparator fc2(.a(bcd[3:0]), .b(4'b0101), .gt(gt2), .eq(eq2), .lt(lt2));
	
	wire res2;
	wire[3:0] output2;
	assign res2 = gt2 | eq2;
	
	wire[3:0] bcd_plus_3_2;
	wire cout2;
	
	fourbit_adder fa2(.a(bcd[3:0]), .b(4'b0011), .cin(1'b0), .sum(bcd_plus_3_2), .cout(cout2));
	mux2to1_fourbit mux2(.a(bcd_plus_3_2), .b(bcd[3:0]), .sel(res2), .out(output2));
	
	wire[3:0] bcd_3_0 = output2;

	assign out = {bcd_7_4, bcd_3_0, binary} << 1;
endmodule