module RCA(s,cout,a,b,cin);

input [3:0] a,b;
input cin;
output [3:0] s;
output cout;

wire c1,c2,c3;

fulladd f0(s[0],c1,a[0],b[0],cin);
fulladd f1(s[1],c2,a[1],b[1],c1);
fulladd f2(s[2],c3,a[2],b[2],c2);
fulladd f3(s[3],cout,a[3],b[3],c3);

endmodule

module fulladd(s,cout,a,b,cin);

input a,b,cin;
output s,cout;

assign s = a^b^cin;
assign cout = (a&b)|(b&cin)|(a&cin);

endmodule
