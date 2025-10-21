module mux(
    input Enable,
    input [1:0] Sel,
    input [3:0] A, [3:0] B, [3:0] C,  [3:0] D,
    output [3:0] Y
    );
    
    assign Y = Sel == 'b00 ? A :
                Sel == 'b01 ? B :
                Sel == 'b10 ? C : D;
endmodule
