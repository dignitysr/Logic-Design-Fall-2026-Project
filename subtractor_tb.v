`timescale 1ns/1ps

module subtractor_tb;

    reg  signed [3:0] A;
    reg  signed [3:0] B;
    wire signed [7:0] R;

    integer i, j;
    integer expected;
    integer error_count;

   
    subtractor uut (
        .A(A),
        .B(B),
        .R(R)
    );

    initial begin
        
        
        A =  7; B =  3; #10;  
        A =  7; B = -8; #10; 
        A = -8; B =  7; #10; 
        A = -8; B = -8; #10;  
        A =  0; B = -8; #10;  
       
        for (i = -8; i <= 7; i = i + 1) begin
            for (j = -8; j <= 7; j = j + 1) begin
                A = i[3:0];
                B = j[3:0];
                #10;
                expected = i - j;

               
                if (R !== expected[7:0]) begin
                    $display("FAIL: A=%0d, B=%0d | Expected=%0d (%b), Got=%0d (%b)",
                             A, B, expected, expected[7:0], R, R);
                    error_count = error_count + 1;
                end
            end
        end

       
        if (error_count == 0)
            $display("PASS: All 256 subtraction test cases succeeded with 0 errors!");
        else
            $display("DONE: Found %0d errors.", error_count);

        $stop;
    end

endmodule