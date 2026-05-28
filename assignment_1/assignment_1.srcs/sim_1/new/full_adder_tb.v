`timescale 1ns / 1ps

module full_adder_tb;

reg A;
reg B;
reg C_in;

wire S;
wire C_out;

full_adder DUT (
    .A(A),
    .B(B),
    .C_in(C_in),
    .S(S),
    .C_out(C_out)
);

initial begin

    A = 0; B = 0; C_in = 0; #10;
    A = 0; B = 0; C_in = 1; #10;
    A = 0; B = 1; C_in = 0; #10;
    A = 0; B = 1; C_in = 1; #10;
    A = 1; B = 0; C_in = 0; #10;
    A = 1; B = 0; C_in = 1; #10;
    A = 1; B = 1; C_in = 0; #10;
    A = 1; B = 1; C_in = 1; #10;

    $finish;

end

endmodule