`timescale 1ns / 1ps

module DPA1_tb;

parameter N = 64;

reg [N-1:0] a,b;
reg cin,signed_en;
wire [N-1:0] final_sum;
wire cout;

DPA1 uut(.a(a),.b(b),.cin(cin),.signed_en(signed_en),.cout(cout),.final_sum(final_sum));

initial
begin
    signed_en = 1;
    a =   -64'd123;
    b =  -64'd15;
    cin = 0;
#10;
    signed_en = 0;
    a = 64'd100;
    b = 64'd20;
    cin = 1;
#10;

$finish;

end

initial 
begin
$shm_open("DPA1.shm");
    $shm_probe("ACTMF");
end


endmodule

