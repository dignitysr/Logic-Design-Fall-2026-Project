`timescale 1ns/1ps

module mux4to1_8bit_tb;

   
    reg  signed [7:0] in0, in1, in2, in3;
    reg         [1:0] sel;
    wire signed [7:0] out;

	 
    mux4to1_8bit uut (
        .in0(in0),
        .in1(in1),
        .in2(in2),
        .in3(in3),
        .sel(sel),
        .out(out)
    );

	
    initial begin

	 $monitor("Time=%0t | sel=%b | in0=%0d, in1=%0d, in2=%0d, in3=%0d => out=%0d (%b)",
                 $time, sel, in0, in1, in2, in3, out, out);

					  
		  in0 =  64;  // Mul (00): 0100_0000
        in1 =  -8;  // Div (01): 1111_1000
        in2 =  14;  // Add (10): 0000_1110
        in3 = -15;  // Sub (11): 1111_0001

        sel = 2'b00; #10; 
        sel = 2'b01; #10; 
        sel = 2'b10; #10; 
        sel = 2'b11; #10; 

		  
		  
        in0 = 8'b1010_0101; 
        in1 = 8'b0101_1010; 
        in2 = 8'b1100_0011; 
        in3 = 8'b0011_1100; 

        sel = 2'b00; #10; 
        sel = 2'b01; #10; 
        sel = 2'b10; #10; 
        sel = 2'b11; #10; 

        $stop;
    end

endmodule