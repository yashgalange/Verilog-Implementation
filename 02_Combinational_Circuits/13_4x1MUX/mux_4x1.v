module mux_4x1 (
    input wire [3:0] a,
    input wire [1:0] sel,
    output wire y
);

assign y = (sel == 2'b00) ? a[0] :
           (sel == 2'b01) ? a[1] :
           (sel == 2'b10) ? a[2] :
           (sel == 2'b11) ? a[3] : 1'b0;
           
endmodule