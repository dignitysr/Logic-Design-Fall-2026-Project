module div (
	input wire[3:0] a,
	input wire[3:0] b,
	output wire[7:0] r,
	output wire[3:0] rem
);
	wire sign_a = a[3];
	wire sign_b = b[3];
	wire[3:0] mag_a, mag_b;
	
	fourbit_negator absA(.a(a), .sign(sign_a), .out(mag_a)); 
	fourbit_negator absB(.a(b), .sign(sign_b), .out(mag_b)); 
	
	wire[3:0] inv_mag_b;
	fourbit_inverter fi(.a(mag_b), .b(inv_mag_b));
	
	wire[3:0] p1, p2, p3, p4, q1, q2, q3, q4;
	
	restore_stage_div st0(.p_in(4'b0000), .q_in(mag_a), .inv_mag_b(inv_mag_b), .p_out(p1), .q_out(q1));
	restore_stage_div st1(.p_in(p1), .q_in(q1), .inv_mag_b(inv_mag_b), .p_out(p2), .q_out(q2));
	restore_stage_div st2(.p_in(p2), .q_in(q2), .inv_mag_b(inv_mag_b), .p_out(p3), .q_out(q3));
	restore_stage_div st3(.p_in(p3), .q_in(q3), .inv_mag_b(inv_mag_b), .p_out(p4), .q_out(q4));
	
	wire q_sign = sign_a ^ sign_b;
	
   wire[7:0] r_signed;
   wire[3:0] rem_signed;

   eightbit_negator en(.a(q4), .sign(q_sign), .out(r_signed));
   fourbit_negator fn(.a(p4), .sign(sign_a), .out(rem_signed));

   wire b_not_zero = (|b);
   assign r = r_signed & {8{b_not_zero}};
   assign rem = rem_signed & {4{b_not_zero}};
endmodule
	