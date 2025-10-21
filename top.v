module top (
    input[15:0] sw,
    input btnL, btnU, btnD, btnR, btnC,
    output[15:0] led
);
    wire [4:0] btn;
    assign btn = {btnL, btnU, btnD, btnR, btnC};
    wire [3:0] data;
    
    mux c1 (
        .A(sw[3:0]),
        .B(sw[7:4]),
        .C(sw[11:8]),
        .D(sw[15:12]),
        .Sel(btn[1:0]),
        .Enable(btn[4]),
        .Y(data)
        );
        
    demux c2 (
        .In(data),
        .Sel(btn[3:2]),
        .A(led[3:0]),
        .B(led[7:4]),
        .C(led[11:8]),
        .D(led[15:12]),
        .Enable(btn[4])
        );
    
    
    endmodule