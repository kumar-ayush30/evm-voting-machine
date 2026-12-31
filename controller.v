module controller (
    input clk,
    input rst_n,
    input start,
    output reg capture_candidate,
    output reg vote_process,
    output reg busy,
    output reg done
);
    localparam IDLE = 2'b00,
               CAPTURE = 2'b01,
               COUNT_VOTE = 2'b10,
               COMPLETE = 2'b11;

    reg [1:0] state;
    reg [1:0] next_state;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            state <= IDLE;
        else
            state <= next_state;
    end

    always @(*) begin
        next_state = state;
        capture_candidate = 1'b0;
        vote_process = 1'b0;
        busy = 1'b0;
        done = 1'b0;

        case (state)
            IDLE: begin
                if (start)
                    next_state = CAPTURE;
            end
            CAPTURE: begin
                capture_candidate = 1'b1;
                busy = 1'b1;
                next_state = COUNT_VOTE;
            end
            COUNT_VOTE: begin
                vote_process = 1'b1;
                busy = 1'b1;
                next_state = COMPLETE;
            end
            COMPLETE: begin
                done = 1'b1;
                next_state = IDLE;
            end
            default: begin
                next_state = IDLE;
            end
        endcase
    end
endmodule
