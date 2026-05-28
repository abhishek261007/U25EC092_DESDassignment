`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.05.2026 22:34:12
// Design Name: 
// Module Name: full_adder
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: Full Adder using Dataflow Modeling
// 
//////////////////////////////////////////////////////////////////////////////////

module full_adder(
    input A,
    input B,
    input C_in,
    output S,
    output C_out
    );

assign S = A ^ B ^ C_in;
assign C_out = (A & B) | (B & C_in) | (A & C_in);

endmodule