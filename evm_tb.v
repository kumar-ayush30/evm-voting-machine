`timescale 1ns/1ps

module evm_tb;
    reg clk;
    reg rst_n;
    reg start;
    reg [1:0] candidate_select;
    reg [1:0] display_select;

    wire capture_candidate;
    wire vote_process;
    wire busy;
    wire done;
    wire [7:0] count_c1;
    wire [7:0] count_c2;
    wire [7:0] count_c3;
    wire [7:0] count_c4;
    wire [7:0] result_count;
    wire full_c1;
    wire full_c2;
    wire full_c3;
    wire full_c4;

    controller CTRL (
        .clk(clk),
        .rst_n(rst_n),
        .start(start),
        .capture_candidate(capture_candidate),
        .vote_process(vote_process),
        .busy(busy),
        .done(done)
    );

    evm_datapath DUT (
        .clk(clk),
        .rst_n(rst_n),
        .candidate_select(candidate_select),
        .capture_candidate(capture_candidate),
        .vote_process(vote_process),
        .display_select(display_select),
        .count_c1(count_c1),
        .count_c2(count_c2),
        .count_c3(count_c3),
        .count_c4(count_c4),
        .result_count(result_count),
        .full_c1(full_c1),
        .full_c2(full_c2),
        .full_c3(full_c3),
        .full_c4(full_c4)
    );

    always #5 clk = ~clk;

    task submit_vote;
        input [1:0] candidate;
        begin
            @(negedge clk);
            candidate_select = candidate;
            start = 1'b1;
            @(negedge clk);
            start = 1'b0;
            wait (done);
            @(negedge clk);
        end
    endtask

    task check_result;
        input [1:0] selected_candidate;
        input [7:0] expected_count;
        begin
            display_select = selected_candidate;
            #1;
            if (result_count !== expected_count) begin
                $display("FAIL: candidate %0d count was %0d, expected %0d",
                         selected_candidate + 1'b1, result_count, expected_count);
                $finish;
            end
        end
    endtask

    integer i;

    initial begin
        clk = 1'b0;
        rst_n = 1'b0;
        start = 1'b0;
        candidate_select = 2'b00;
        display_select = 2'b00;

        repeat (2) @(negedge clk);
        rst_n = 1'b1;

        submit_vote(2'b00);
        submit_vote(2'b00);
        submit_vote(2'b01);
        submit_vote(2'b11);

        check_result(2'b00, 8'd2);
        check_result(2'b01, 8'd1);
        check_result(2'b10, 8'd0);
        check_result(2'b11, 8'd1);

        for (i = 0; i < 253; i = i + 1)
            submit_vote(2'b00);
        if (count_c1 !== 8'd255 || full_c1 !== 1'b1) begin
            $display("FAIL: candidate 1 did not reach its full count");
            $finish;
        end

        submit_vote(2'b00);
        if (count_c1 !== 8'd255) begin
            $display("FAIL: candidate 1 counter changed after reaching full");
            $finish;
        end

        $display("PASS: EVM controller, datapath, mux, and vote counters");
        $finish;
    end
endmodule
