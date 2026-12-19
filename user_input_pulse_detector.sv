module user_input_pulse_detector(input clk, input rst, input user_in, output logic pulse_out);

    logic cur_val;
    always_ff @ (posedge clk) begin
        if (rst) begin
            cur_val <= 1'b0;
            pulse_out <= 1'b0;
        end
        else begin
            if (cur_val == 1'b0 && user_in == 1'b1) pulse_out <= 1'b1;
            else pulse_out <= 1'b0;
            cur_val <= user_in;
        end
    end

endmodule
