module RCA_tb;

reg [3:0] a,b;
reg cin;
wire [3:0] s;
wire cout;

RCA uut(.a(a),.b(b),.cin(cin),.s(s),.cout(cout));
initial begin
    a=4'b0101;
    b=4'b1010;
    cin=0;
    #10

    a=4'b1010;
    b=4'b1100;
    cin=1;
    #10

    $finish;


end

initial begin
$shm_open("RCA.shm");
$shm_probe("ACTMF");
end

endmodule
