module code_compare(
    input [1:0] cur_code,
    input c1, c2, c3, c4,
    output logic is_match,
    output logic is_not_match
);

    logic button_pressed;
    assign button_pressed = c1 | c2 | c3 | c4;

    always_comb begin
        is_match = 1'b0;
        is_not_match = 1'b0;
        if (button_pressed) begin
            case (cur_code)
                2'b00: begin
                    is_match = c1;
                    is_not_match = ~c1;
                end
                2'b01: begin
                    is_match = c2;
                    is_not_match = ~c2;
                end
                2'b10: begin
                    is_match = c3;
                    is_not_match = ~c3;
                end
                2'b11: begin
                    is_match = c4;
                    is_not_match = ~c4;
                end
            endcase
        end
    end

endmodule