module game_tb;

    logic clk, rst, c1, c2, c3, c4;
    logic [3:0] player_leds, seq_leds;
    logic is_correct, is_incorrect;

    logic [3:0] generated_codes [3:0];
    integer generated_count;

    game_controller dut(
        .clk(clk),
        .rst(rst),
        .c1(c1),
        .c2(c2),
        .c3(c3),
        .c4(c4),
        .player_leds(player_leds),
        .seq_leds(seq_leds),
        .is_correct(is_correct),
        .is_incorrect(is_incorrect)
    );

    always #5 clk = ~clk;

    // Capture every newly generated colour
    always @(negedge clk) begin
        if (seq_leds != 4'b0000 && generated_count < 4) begin
            generated_codes[generated_count] = seq_leds;
            generated_count = generated_count + 1;
        end
    end

    task automatic press_button(input logic [3:0] colour);
        begin
            case (colour)
                4'b0001: c1 = 1'b1;
                4'b0010: c2 = 1'b1;
                4'b0100: c3 = 1'b1;
                4'b1000: c4 = 1'b1;
            endcase

            repeat (20) @(posedge clk);

            c1 = 0;
            c2 = 0;
            c3 = 0;
            c4 = 0;

            // Allow debounce logic to register button release
            repeat (20) @(posedge clk);
        end
    endtask

    function automatic [3:0] wrong_colour(input logic [3:0] colour);
        case (colour)
            4'b0001: wrong_colour = 4'b0010;
            default: wrong_colour = 4'b0001;
        endcase
    endfunction

    initial begin
        clk = 0;
        rst = 1;
        c1 = 0;
        c2 = 0;
        c3 = 0;
        c4 = 0;
        generated_count = 0;

        repeat (3) @(posedge clk);
        @(negedge clk);
        rst = 0;

        // Start game
        press_button(4'b0001);

        // Play four rounds
        for (int round_num = 0; round_num < 4; round_num++) begin

            // Wait for the next random colour to be generated
            wait (generated_count == round_num + 1);

            // Reproduce the entire sequence
            for (int j = 0; j <= round_num; j++) begin

                if (round_num == 3 && j == 3) begin
                    // Deliberately enter the wrong fourth colour
                    press_button(wrong_colour(generated_codes[j]));
                end
                else begin
                    // Enter the correct colour
                    press_button(generated_codes[j]);
                end

                if (is_incorrect) begin
                    $display("Game over at round %0d, input %0d",
                             round_num + 1, j + 1);
                    $finish;
                end
            end
        end

        $finish;
    end

endmodule