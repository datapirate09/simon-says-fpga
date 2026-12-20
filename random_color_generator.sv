module random_color_generator(input clk, input rst, input load_next, 
    input clear, output logic [1:0] out);

    logic [3:0] shift_reg_one;
    logic [3:0] shift_reg_two;

    assign out = {shift_reg_one[0], shift_reg_two[0]};
    
    always_ff @ (posedge clk) begin
        if (rst) begin
            shift_reg_one <= 4'b1001;
            shift_reg_two <= 4'b0101;
        end
        else if (clear) begin
            shift_reg_one <= 4'b1001;
            shift_reg_two <= 4'b0101;
        end
        else begin
            if (load_next) begin
                shift_reg_one <= {
                    shift_reg_one[0] ^ shift_reg_one[1],
                    shift_reg_one[3:1]
                };
                shift_reg_two <= {
                    shift_reg_two[0] ^ shift_reg_two[1],
                    shift_reg_two[3:1]
                };
            end
        end
    end

endmodule