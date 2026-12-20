module game_tb;

    logic clk, rst, c1, c2, c3, c4;
    logic [3:0] player_leds, seq_leds;
    logic is_correct, is_incorrect;

    logic [3:0] expected_code;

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

            repeat (5) @(posedge clk);
        end
    endtask

    initial begin
        clk = 0;
        rst = 1;
        c1 = 0;
        c2 = 0;
        c3 = 0;
        c4 = 0;

        repeat (3) @(posedge clk);
        rst = 0;

        press_button(4'b0001);

        for (int i = 0; i < 4; i++) begin

            wait (seq_leds != 4'b0000);
            expected_code = seq_leds;

            if (i < 3) begin
                press_button(expected_code);
            end
            else begin
                case (expected_code)
                    4'b0001: press_button(4'b0010);
                    default: press_button(4'b0001);
                endcase
            end

            wait (is_correct || is_incorrect);
            repeat (2) @(posedge clk);
        end

        $finish;
    end

endmodule