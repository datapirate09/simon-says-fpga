module user_input_synchronizer(input clk, input rst, input user_in, output logic user_out);

    logic user_out_partial;
    always_ff @ (posedge clk) begin
        if (rst) begin
            user_out_partial <= 1'b0;
            user_out <= 1'b0;
        end
        else begin
            user_out_partial <= user_in;
            user_out <= user_out_partial;
        end
    end

endmodule
