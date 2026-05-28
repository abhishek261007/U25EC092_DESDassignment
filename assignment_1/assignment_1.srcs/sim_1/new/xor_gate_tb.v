`timescale 1ns / 1ps

module xor_gate_tb;

reg A;
reg B;

wire Y;

// Instantiate XOR Gate
xor_gate DUT (
    .A(A),
    .B(B),
    .Y(Y)
);

initial begin

    A = 0; B = 0; #10;
    A = 0; B = 1; #10;
    A = 1; B = 0; #10;
    A = 1; B = 1; #10;

end

endmodule