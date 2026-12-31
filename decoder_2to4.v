module decoder_2to4 (
    input [1:0] A,
    output reg [3:0] y
);

    parameter A0 = 2'b00,
              A1 = 2'b01,
              A2 = 2'b10,
              A3 = 2'b11;

    always @(*) begin
        case (A)
            A0: y = 4'b0001;
            A1: y = 4'b0010;
            A2: y = 4'b0100;
            A3: y = 4'b1000;
            default: y = 4'b0000;
        endcase
    end
endmodule

