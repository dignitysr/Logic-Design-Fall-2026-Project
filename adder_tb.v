`timescale 1ns/1ps

module adder_tb;

    reg signed [3:0] a, b;
    wire signed [7:0] r;
	 integer i, j, errors;

    adder uut (.A(a), .B(b), .R(r));

    initial begin
        errors = 0;
        for (i = -8; i <= 7; i = i + 1)
            for (j = -8; j <= 7; j = j + 1)
            begin
                a = i; b = j;
                #5;

                if (r !== i + j) 
					 begin
                    errors = errors + 1;
                end
            end

        if (errors == 0)
            $display("All cases are correct");
        else
            $display("Error found", errors);

        $stop;
    end
endmodule