`timescale 1ns / 1ps

module ALU_tb;

    reg  signed [3:0]  a;
    reg  signed [3:0]  b;
    reg         [1:0]  sel;

    wire        [13:0] r;
    wire        [7:0]  rem;
    wire               dzf;
    wire               zf;
    wire               sf;
	 

    reg  signed [7:0]  exp_r_tcp;
    reg  signed [3:0]  exp_rem_tcp;
    reg                exp_dzf;
    reg                exp_zf;
    reg                exp_sf;
    reg         [7:0]  exp_r_abs;
    reg         [7:0]  exp_r_bcd;

    integer op, i, j, errors;

    ALU uut (
        .a  (a),
        .b  (b),
        .sel(sel),
        .r  (r),
        .rem(rem),
        .dzf(dzf),
        .zf (zf),
        .sf (sf)
    );

    initial begin
        errors = 0;

        $display("=========================================================");
        $display("  Starting Exhaustive 1024-Case Testbench for 'ALU'");
        $display("=========================================================");

        for (op = 0; op < 4; op = op + 1) begin
            for (i = -8; i <= 7; i = i + 1) begin
                for (j = -8; j <= 7; j = j + 1) begin
                    sel = op[1:0];
                    a   = i[3:0];
                    b   = j[3:0];
                    #10;

                    exp_dzf     = 1'b0;
                    exp_rem_tcp = 4'sd0;

                    case (sel)
                        2'b00: begin // Multiplication
                            exp_r_tcp = a * b;
                        end
                        2'b01: begin // Division
                            if (b == 4'sd0) begin
                                exp_dzf     = 1'b1;
                                exp_r_tcp   = 8'sd0;
                                exp_rem_tcp = 4'sd0;
                            end else begin
                                exp_r_tcp   = $signed({{4{a[3]}}, a}) / $signed({{4{b[3]}}, b});
                                exp_rem_tcp = a % b;
                            end
                        end
                        2'b10: begin // Addition
                            exp_r_tcp = $signed({{4{a[3]}}, a}) + $signed({{4{b[3]}}, b});
                        end
                        2'b11: begin // Subtraction
                            exp_r_tcp = $signed({{4{a[3]}}, a}) - $signed({{4{b[3]}}, b});
                        end
                    endcase

                    exp_sf    = exp_r_tcp[7];
                    exp_zf    = (exp_r_tcp == 8'sd0);
                    exp_r_abs = exp_r_tcp[7] ? -exp_r_tcp : exp_r_tcp;
                    exp_r_bcd = ((exp_r_abs / 10) << 4) | (exp_r_abs % 10);

                    if (uut.r_tcp   !== exp_r_tcp   ||
                        uut.out_rem !== exp_rem_tcp ||
                        uut.r_bcd   !== exp_r_bcd   ||
                        dzf         !== exp_dzf     ||
                        zf          !== exp_zf      ||
                        sf          !== exp_sf) begin

                        $display("ERROR [sel=%b a=%3d b=%3d] Got r_tcp=%4d rem=%3d bcd=%h (SF=%b ZF=%b DZF=%b) | Exp r_tcp=%4d rem=%3d bcd=%h (SF=%b ZF=%b DZF=%b)",
                                 sel, a, b,
                                 $signed(uut.r_tcp), $signed(uut.out_rem), uut.r_bcd, sf, zf, dzf,
                                 exp_r_tcp, exp_rem_tcp, exp_r_bcd, exp_sf, exp_zf, exp_dzf);
                        errors = errors + 1;
                    end
                end
            end
        end

        $display("=========================================================");
        if (errors == 0)
            $display("  PASS: All 1024 ALU test cases matched!");
        else
            $display("  FAIL: Found %0d error(s). Check transcript above.", errors);
        $display("=========================================================");

        $finish;
    end

endmodule