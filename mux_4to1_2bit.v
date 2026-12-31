module mux_4to1_2bit (
    input [1:0] i0, i1, i2, i3,
    input [1:0] sel,
    output reg [1:0] y
);
    parameter s0 = 2'b00,
              s1 = 2'b01,
              s2 = 2'b10,
              s3 = 2'b11;

    always @(*) begin
        case (sel)
            s0: y = i0;
            s1: y = i1;
            s2: y = i2;
            s3: y = i3;
            default: y = 2'b00;
        endcase
    end
endmodule

