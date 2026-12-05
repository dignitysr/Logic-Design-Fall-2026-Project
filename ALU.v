module ALU (
	input wire[3:0] a,
	input wire[3:0] b,
	input wire[1:0] sel,
	output wire[13:0] r,
	output wire[7:0] rem,
	output wire dzf,
	output wire zf,
	output wire sf
);

	wire[7:0] addition;
	wire[7:0] subtraction;
	wire[7:0] multiplication;
	wire[7:0] division;
	
	wire[3:0] rem_tcp;
	
	adder add(.A(a), .B(b), .R(addition));
	subtractor s(.A(a), .B(b), .R(subtraction));
	Multiplier m(.A(a), .B(b), .R(multiplication));
	div d(.a(a), .b(b), .r(division), .rem(rem_tcp));
	
	wire[7:0] r_tcp;
	
	mux4to1_8bit mux1(.in0(multiplication), .in1(division), .in2(addition), .in3(subtraction), .sel(sel), .out(r_tcp));

	wire s_rem = sel[0] & (~sel[1]);
	wire[3:0] out_rem;
	
	mux2to1_fourbit mux2(.a(rem_tcp), .b(4'b0000), .sel(s_rem), .out(out_rem));
		
	assign sf = r_tcp[7];
	assign zf = ~(|r_tcp);
	assign dzf = ~(|b) & s_rem;
	
	wire[3:0] rem_absolute;
	wire[7:0] r_absolute;
	
	abs_4bit abs4(.in(out_rem), .out(rem_absolute));
	abs_8bit abs8(.in(r_tcp), .out(r_absolute));
	
	wire[7:0] r_bcd;
	
	eightbit_binary_to_bcd to_bcd(.in(r_absolute), .out(r_bcd));
	
	SEGMENTDEC seg1(.bcd(r_bcd[3:0]), .segment(r[6:0]));
	SEGMENTDEC seg2(.bcd(r_bcd[7:4]), .segment(r[13:7]));
	
	SEGMENTDEC seg3(.bcd(rem_absolute), .segment(rem));
	
endmodule