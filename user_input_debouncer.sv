module user_input_debouncer(input clk, input rst, input user_in, output logic debounced_out);

    logic [11:0] ctr;
    logic cur_in;
    always_ff @ (posedge clk) begin
        if (rst) begin
            ctr <= 12'd0;
            cur_in <= 1'b0;
            debounced_out <= 1'b0;
        end
        else begin
            if (cur_in == user_in) begin
                if (ctr == 12'd1000) begin
                    ctr <= 12'd0;
                    debounced_out <= cur_in;
                end
                else ctr <= ctr + 1'b1;
            end
            else begin
                ctr <= 12'd0;
                cur_in <= user_in;
            end
        end
    end

endmodule
