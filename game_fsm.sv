module game_fsm(input clk, input rst, input start_game, input is_match, input seq_done,
    input is_not_match, output logic write_new_code, output logic start_seq, 
    output logic clear, output logic load_next, output logic incr_index,
    output logic is_correct, output logic is_incorrect);

    logic [1:0] state, next_state;
    parameter logic [1:0] IDLE = 2'b00;
    parameter logic [1:0] GENERATE_CODE = 2'b01;
    parameter logic [1:0] LOAD_CODE = 2'b11;
    parameter logic [1:0] WAIT_SEQ = 2'b10;
    
    always_comb begin
        next_state = state;
        write_new_code = 1'b0;
        start_seq = 1'b0;
        clear = 1'b0;
        load_next = 1'b0;
        incr_index = 1'b0;
        is_correct = 1'b0;
        is_incorrect = 1'b0;

        case(state)
            IDLE: begin
                clear = 1'b1;
                if (start_game) next_state = GENERATE_CODE;
            end
            GENERATE_CODE: begin
                load_next = 1'b1;
                next_state = LOAD_CODE;
            end
            LOAD_CODE: begin
                write_new_code = 1'b1;
                start_seq = 1'b1;
                next_state = WAIT_SEQ;
            end
            WAIT_SEQ: begin
                if (seq_done) begin
                    is_correct = 1'b1;
                    next_state =  GENERATE_CODE;
                end
                else if (is_match) incr_index = 1'b1;
                else if (is_not_match) begin
                    is_incorrect = 1'b1;
                    next_state = IDLE;
                end
            end
        endcase
    end

    always_ff @ (posedge clk) begin
        if (rst) state <= IDLE;
        else state <= next_state;
    end

endmodule
