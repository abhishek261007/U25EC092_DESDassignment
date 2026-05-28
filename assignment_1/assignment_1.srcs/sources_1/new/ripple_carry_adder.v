`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.05.2026 22:34:12
// Design Name: 
// Module Name: ripple_carry_adder
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 4-Bit Ripple Carry Adder
// 
//////////////////////////////////////////////////////////////////////////////////

module ripple_carry_adder(
    input [3:0] A,
    input [3:0] B,
    input C_in,
    output [3:0] S,
    output C_out
    );

wire c1, c2, c3;

// Full Adder 0
full_adder FA0 (
    .A(A[0]),
    .B(B[0]),
    .C_in(C_in),
    .S(S[0]),
    .C_out(c1)
);

// Full Adder 1
full_adder FA1 (
    .A(A[1]),
    .B(B[1]),
    .C_in(c1),
    .S(S[1]),
    .C_out(c2)
);

// Full Adder 2
full_adder FA2 (
    .A(A[2]),
    .B(B[2]),
    .C_in(c2),
    .S(S[2]),
    .C_out(c3)
);

// Full Adder 3
full_adder FA3 (
    .A(A[3]),
    .B(B[3]),
    .C_in(c3),
    .S(S[3]),
    .C_out(C_out)
);

endmodule