module SEGMENTDEC(
input wire [3:0] bcd,
output wire [7:0] segment
);
 wire W = bcd[3], X = bcd[2], Y = bcd[1], Z = bcd[0];
wire a= W|Y|~(X^Z),  b=~X |~(Y^Z), c=X|~Y|Z;
wire d=(~X&(~Z|Y))| W| (X&Z&~Y)|(~Z&Y), e=(~Z&(Y|~X)), f=(X&~Z)|(~Y&(X|~Z))|W;
wire g=(Y&~Z)|W|(X^Y);

assign segment[7]=0;
assign segment[6:0]={a,b,c,d,e,f,g};
endmodule