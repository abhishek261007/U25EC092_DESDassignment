`timescale 1ns / 1ps

module comparator_2bit_tb;

reg a0;
reg a1;
reg b0;
reg b1;

wire altb;
wire agtb;
wire aeqb;

// Instantiate Comparator
comparator_2bit DUT (
    .a0(a0),
    .a1(a1),
    .b0(b0),
    .b1(b1),
    .altb(altb),
    .agtb(agtb),
    .aeqb(aeqb)
);

initial begin

    // A = 00, B = 00
    a1 = 0; a0 = 0;
    b1 = 0; b0 = 0;
    #10;

    // A = 01, B = 10
    a1 = 0; a0 = 1;
    b1 = 1; b0 = 0;
    #10;

    // A = 11, B = 01
    a1 = 1; a0 = 1;
    b1 = 0; b0 = 1;
    #10;

    // A = 10, B = 10
    a1 = 1; a0 = 0;
    b1 = 1; b0 = 0;
    #10;

    $finish;

end

endmodule