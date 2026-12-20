module game_controller(
    input logic clk,
    input logic rst,
    input logic c1,
    input logic c2,
    input logic c3,
    input logic c4,
    output logic [3:0] player_leds,
    output logic [3:0] seq_leds,
    output logic is_correct,
    output logic is_incorrect
);

    logic out_c1, out_c2, out_c3, out_c4;
    logic is_match, is_not_match;
    logic write_new_code, start_seq, clear, load_next, incr_index;
    logic seq_done;
    logic [1:0] code, cur_code;

    user_inputs inputs(
        .clk(clk),
        .rst(rst),
        .c1(c1),
        .c2(c2),
        .c3(c3),
        .c4(c4),
        .out_c1(out_c1),
        .out_c2(out_c2),
        .out_c3(out_c3),
        .out_c4(out_c4),
        .player_leds(player_leds)
    );

    game_fsm fsm(
        .clk(clk),
        .rst(rst),
        .start_game(out_c1 | out_c2 | out_c3 | out_c4),
        .is_match(is_match),
        .seq_done(seq_done),
        .is_not_match(is_not_match),
        .write_new_code(write_new_code),
        .start_seq(start_seq),
        .clear(clear),
        .load_next(load_next),
        .incr_index(incr_index),
        .is_correct(is_correct),
        .is_incorrect(is_incorrect)
    );

    random_color_generator color_generator(
        .clk(clk),
        .rst(rst),
        .load_next(load_next),
        .clear(clear),
        .out(code)
    );

    code_store sequence_store(
        .clk(clk),
        .rst(rst),
        .clear(clear),
        .write_new_code(write_new_code),
        .code(code),
        .start_seq(start_seq),
        .incr_index(incr_index),
        .cur_code(cur_code),
        .seq_done(seq_done),
        .seq_leds(seq_leds)
    );

    code_compare comparator(
        .cur_code(cur_code),
        .c1(out_c1),
        .c2(out_c2),
        .c3(out_c3),
        .c4(out_c4),
        .is_match(is_match),
        .is_not_match(is_not_match)
    );

endmodule
