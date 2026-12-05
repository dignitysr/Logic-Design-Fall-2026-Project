`timescale 1ns / 1ps

module eightbit_binary_to_bcd_tb;
    reg  [7:0] in;
    wire [7:0] out;
    integer i, errors;
    reg  [7:0] exp_bcd;

    eightbit_binary_to_bcd uut (.in(in), .out(out));

    initial begin
        errors = 0;
        for (i = 0; i <= 64; i = i + 1) begin
            in = i[7:0];
            #10;
            exp_bcd = ((i / 10) << 4) | (i % 10);
            if (out !== exp_bcd) begin
                $display("ERROR: in=%0d | Got BCD=%h | Exp BCD=%h", i, out, exp_bcd);
                errors = errors + 1;
            end
        end
        if (errors == 0)
            $display("PASS: All values 0..64 converted to BCD properly!");
        $finish;
    end
endmodule