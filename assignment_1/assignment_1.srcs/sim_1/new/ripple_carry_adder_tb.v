`timescale 1ns / 1ps

module ripple_carry_adder_tb;

reg [3:0] A;
reg [3:0] B;
reg C_in;

wire [3:0] S;
wire C_out;

// Instantiate Ripple Carry Adder
ripple_carry_adder DUT (
    .A(A),
    .B(B),
    .C_in(C_in),
    .S(S),
    .C_out(C_out)
);

initial begin

    // 0000 + 0000
    A = 4'b0000;
    B = 4'b0000;
    C_in = 0;
    #10;

    // 0011 + 0101
    A = 4'b0011;
    B = 4'b0101;
    C_in = 0;
    #10;

    // 1111 + 0001
    A = 4'b1111;
    B = 4'b0001;
    C_in = 0;
    #10;

    // 1010 + 0101 + carry
    A = 4'b1010;
    B = 4'b0101;
    C_in = 1;
    #10;

    $finish;

end

endmodule