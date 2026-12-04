module subtractor (
    input  [3:0] A,   
    input  [3:0] B,   
    output [7:0] R   
);

    wire [3:0] B_inv;
    wire c1, c2, c3, c4, c5; 
    wire [4:0] S;            

   
    not g0 (B_inv[0], B[0]);
    not g1 (B_inv[1], B[1]);
    not g2 (B_inv[2], B[2]);
    not g3 (B_inv[3], B[3]);

   
    full_adder fa0 (.a(A[0]), .b(B_inv[0]), .cin(1'b1), .sum(S[0]), .cout(c1));
    full_adder fa1 (.a(A[1]), .b(B_inv[1]), .cin(c1),   .sum(S[1]), .cout(c2));
    full_adder fa2 (.a(A[2]), .b(B_inv[2]), .cin(c2),   .sum(S[2]), .cout(c3));
    full_adder fa3 (.a(A[3]), .b(B_inv[3]), .cin(c3),   .sum(S[3]), .cout(c4));

   
    full_adder fa4 (.a(A[3]), .b(B_inv[3]), .cin(c4),   .sum(S[4]), .cout(c5));

    assign R[4:0] = S[4:0];
    assign R[5]   = S[4];
    assign R[6]   = S[4];
    assign R[7]   = S[4];

endmodule


