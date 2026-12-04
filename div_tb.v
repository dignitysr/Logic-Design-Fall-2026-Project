`timescale 1ns / 1ps
module div_tb;

    // Inputs to divider (signed so we can loop -8 to +7 easily)
    reg  signed [3:0] a;
    reg  signed [3:0] b;

    // Outputs from divider
    wire signed [7:0] r;
    wire signed [3:0] rem;
    wire              dbz;

    // Expected values for automated verification
    reg  signed [7:0] exp_r;
    reg  signed [3:0] exp_rem;
    reg               exp_dbz;

    integer i, j, errors;

    // Instantiate your Unit Under Test (UUT)
    div uut (
        .a  (a),
        .b  (b),
        .r  (r),
        .rem(rem),
        .dbz(dbz)
    );

    initial begin
        errors = 0;

        $display("=========================================================");
        $display("  Starting Exhaustive 256-Case Testbench for 'divider'");
        $display("=========================================================");

        // Loop through every possible 4-bit signed value (-8 to +7) for A and B
        for (i = -8; i <= 7; i = i + 1) begin
            for (j = -8; j <= 7; j = j + 1) begin
                a = i[3:0];
                b = j[3:0];
                #10; // Wait 10ns for combinational logic to settle

                // Calculate expected values
                exp_dbz = (b == 4'sd0);

                if (exp_dbz) begin
                    // When b == 0, your outer ALU gates r and rem to 0, so only verify dbz
                    if (dbz !== 1'b1) begin
                        $display("ERROR [Div by Zero]: a=%0d, b=%0d | Got dbz=%b (Expected 1)", a, b, dbz);
                        errors = errors + 1;
                    end
                end else begin
                    // Sign-extend 'a' and 'b' to 8 bits before dividing so (-8)/(-1) = +8 doesn't overflow in Verilog
                    exp_r   = $signed({{4{a[3]}}, a}) / $signed({{4{b[3]}}, b});
                    exp_rem = a % b;

                    if (r !== exp_r || rem !== exp_rem || dbz !== 1'b0) begin
                        $display("ERROR: a=%3d (%b), b=%3d (%b) | Got r=%4d rem=%3d dbz=%b | Exp r=%4d rem=%3d dbz=0",
                                 a, a, b, b, r, rem, dbz, exp_r, exp_rem);
                        errors = errors + 1;
                    end
                end
            end
        end

        $display("=========================================================");
        if (errors == 0)
            $display("  PASS: All 256 combinations matched expected results!");
        else
            $display("  FAIL: Found %0d error(s). Check transcript above.", errors);
        $display("=========================================================");

        $finish;
    end

endmodule