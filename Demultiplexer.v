module demux(
    input [3:0] In,
    input [1:0] Sel,
    input Enable,
    output [3:0] A,
    output [3:0] B,
    output [3:0] C,
    output [3:0] D
);

    assign A = (Sel[0] == 1'b0 && Sel[1] == 1'b0 ? In : 0); // Drive Y1 if Sel == 0
    assign B = (Sel[0] == 1'b1 && Sel[1] == 1'b0 ? In : 0); // Drive Y2 if Sel == 1
    assign C = (Sel[0] == 1'b0 && Sel[1] == 1'b1 ? In : 0); // Drive Y3 if Sel == 2
    assign D = (Sel[0] == 1'b1 && Sel[1] == 1'b1 ? In : 0); // Drive Y4 if Sel == 3

endmodule

