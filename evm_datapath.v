
module evm_datapath (
    input clk,
    input rst_n,

    input [1:0] candidate_select,
    input capture_candidate,
    input vote_process,

    input [1:0] display_select,

    output [7:0] count_c1,
    output [7:0] count_c2,
    output [7:0] count_c3,
    output [7:0] count_c4,

    output [7:0] result_count,

    output full_c1,
    output full_c2,
    output full_c3,
    output full_c4
);

    reg [1:0] candidate_reg;

    wire [3:0] candidate_enable;
    wire [3:0] counter_enable;

    // Candidate register
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            candidate_reg <= 2'b00;
        else if (capture_candidate)
            candidate_reg <= candidate_select;
    end

    // Candidate decoder
    decoder_2to4 DEC (
        .A(candidate_reg),
        .y(candidate_enable)
    );

    // Counter enable logic
    assign counter_enable =
        candidate_enable & {4{vote_process}};

    // Candidate 1 counter
    vote_counter C1 (
        .clk(clk),
        .rst(rst_n),
        .enable(counter_enable[0]),
        .count(count_c1),
        .full(full_c1)
    );

    // Candidate 2 counter
    vote_counter C2 (
        .clk(clk),
        .rst(rst_n),
        .enable(counter_enable[1]),
        .count(count_c2),
        .full(full_c2)
    );

    // Candidate 3 counter
    vote_counter C3 (
        .clk(clk),
        .rst(rst_n),
        .enable(counter_enable[2]),
        .count(count_c3),
        .full(full_c3)
    );

    // Candidate 4 counter
    vote_counter C4 (
        .clk(clk),
        .rst(rst_n),
        .enable(counter_enable[3]),
        .count(count_c4),
        .full(full_c4)
    );

    // Result selection MUX
    mux_4to1_8bit MUX (
        .i0(count_c1),
        .i1(count_c2),
        .i2(count_c3),
        .i3(count_c4),
        .sel(display_select),
        .y(result_count)
    );

endmodule


