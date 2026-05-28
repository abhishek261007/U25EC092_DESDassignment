`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.05.2026 22:34:12
// Design Name: 
// Module Name: comparator_2bit
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 2-Bit Comparator
// 
//////////////////////////////////////////////////////////////////////////////////

module comparator_2bit(
    input a0,
    input a1,
    input b0,
    input b1,
    output altb,
    output agtb,
    output aeqb
);

// a1a0 compared with b1b0

assign altb = (~a1 & b1) | ((a1 ~^ b1) & (~a0 & b0));

assign agtb = (a1 & ~b1) | ((a1 ~^ b1) & (a0 & ~b0));

assign aeqb = (a1 ~^ b1) & (a0 ~^ b0);

endmodule