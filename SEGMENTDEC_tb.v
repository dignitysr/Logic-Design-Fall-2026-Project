`timescale 1ns/1ps

module SEGMENTDEC_tb;
    reg  [3:0] bcd;
    wire [7:0] segment;          // {a,b,c,d,e,f,g,dp}

    reg  [7:0] expected [0:9];
    integer i, errors;

    SEGMENTDEC dut (
        .bcd(bcd),
        .segment(segment)
    );

    initial begin
        // Common cathode (1 = ON), order {a,b,c,d,e,f,g,dp}
        expected[0] = 8'b11111100;
        expected[1] = 8'b01100000;
        expected[2] = 8'b11011010;
        expected[3] = 8'b11110010;
        expected[4] = 8'b01100110;
        expected[5] = 8'b10110110;
        expected[6] = 8'b10111110;
        expected[7] = 8'b11100000;
        expected[8] = 8'b11111110;
        expected[9] = 8'b11110110;

        errors = 0;
        $display("digit | abcdefg dp | expected");

        for (i = 0; i <= 9; i = i + 1) begin
            bcd = i;
            #10;
            $display("  %0d   | %b %b  | %b %b  %s",
                     i, segment[7:1], segment[0],
                     expected[i][7:1], expected[i][0],
                     (segment === expected[i]) ? "OK" : "FAIL");
            if (segment !== expected[i]) errors = errors + 1;
        end

        if (errors == 0) $display("PASS: all 10 digits correct");
        else             $display("FAILED: %0d errors", errors);

        $finish;
    end
endmodule