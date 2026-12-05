module Multiplier(
input wire signed [3:0] A,
input wire  signed [3:0] B,
output wire  signed [7:0] R,
output wire SF
);
wire P00= A[0]&B[0], P10=A[1]&B[0] , P20=A[2]&B[0];
wire P01= A[0]&B[1], P11=A[1]&B[1] , P21=A[2]&B[1];
wire P02= A[0]&B[2], P12=A[1]&B[2] , P22=A[2]&B[2];
wire P33=A[3]&B[3];
wire P30n = ~(A[3]&B[0]), P31n = ~(A[3]&B[1]), P32n = ~(A[3]&B[2]);
wire P03n = ~(A[0]&B[3]), P13n = ~(A[1]&B[3]), P23n = ~(A[2]&B[3]);
wire [4:0] Sum1 = {1'b1, P30n, P20, P10} + {P31n, P21, P11, P01};
wire [4:0] Sum2 = {1'b0, Sum1[4:1]}+{1'b0, P32n, P22, P12, P02};
wire [4:0] Sum3 = {1'b0, Sum2[4:1]}+{1'b0, P33,  P23n, P13n, P03n};
assign SF= ~Sum3[4];
assign R = {~Sum3[4], Sum3[3:0], Sum2[0], Sum1[0], P00};
endmodule