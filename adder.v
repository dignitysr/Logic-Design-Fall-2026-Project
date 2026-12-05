module adder (
    input  [3:0] A, B,
    output [7:0] R
);
    // bt5aleih 5 bits badal 4 bits 
    wire [4:0] A5 = {A[3], A};
    wire [4:0] B5 = {B[3], B};

    // el wires bta3et el sum
    wire [4:0] sum5;
    wire c1, c2, c3, c4, c_unused;

    full_adder fa0 (.a(A5[0]), .b(B5[0]), .cin(1'b0), .sum(sum5[0]), .cout(c1));
    full_adder fa1 (.a(A5[1]), .b(B5[1]), .cin(c1),   .sum(sum5[1]), .cout(c2));
    full_adder fa2 (.a(A5[2]), .b(B5[2]), .cin(c2),   .sum(sum5[2]), .cout(c3));
    full_adder fa3 (.a(A5[3]), .b(B5[3]), .cin(c3),   .sum(sum5[3]), .cout(c4));
    full_adder fa4 (.a(A5[4]), .b(B5[4]), .cin(c4),   .sum(sum5[4]), .cout(c_unused));

    // bt5aleih badal 5 bits yb2a 8 bits 
    assign R = {{3{sum5[4]}}, sum5};
endmodule