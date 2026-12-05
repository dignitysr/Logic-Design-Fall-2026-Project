`timescale 1ns/1ps

module Multiplier_tb;
    reg  signed [3:0] A, B;
    wire  signed [7:0] R;
	 wire SF;
    Multiplier dut (
        .A(A),
        .B(B),
        .R(R),
		  .SF(SF)
    );

    initial begin
      A = 3; B = 7; 
		#10;
    $finish;
    end
endmodule