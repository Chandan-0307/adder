`timescale 1ns / 1ps

module DPA_tb;

parameter N = 8;

reg [N-1:0] a,b;
reg cin;
reg mode;
wire [N-1:0] sum;
wire cout;
wire [N-1:0] signed_sum,unsigned_sum;
wire negative_flag,zero_flag,overflow_flag;

DPA uut(.cout(cout),.sum(sum),.a(a),.b(b),.cin(cin),.signed_sum(signed_sum),.unsigned_sum(unsigned_sum),.mode(mode),
    .negative_flag(negative_flag),.zero_flag(zero_flag),.overflow_flag(overflow_flag));


initial begin
    mode=1;
    a = 8'd100;
    b = -8'd155;
    cin = 0;
    #10;
    
    mode=0;
    a = 8'b10101010;
    b = 8'b01010101;
    cin = 1;
    #10;

    $finish;
end

initial begin
    $shm_open("DPA.shm");
    $shm_probe("ACTMF");
end

endmodule
