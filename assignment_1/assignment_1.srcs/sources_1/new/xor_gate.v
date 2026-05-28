`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.05.2026 22:34:12
// Design Name: 
// Module Name: xor_gate
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: XOR Gate
// 
//////////////////////////////////////////////////////////////////////////////////

module xor_gate(
    input A,
    input B,
    output Y
    );

assign Y = A ^ B;

endmodule