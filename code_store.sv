module code_store(input clk, input rst, input clear, input write_new_code, input [1:0] code, 
    input start_seq, input incr_index, output logic [1:0] cur_code, output logic seq_done);

    logic [1:0] locations [63:0];
    logic [5:0] write_ptr;
    logic [5:0] read_ptr;

    assign cur_code = locations[read_ptr];
    assign seq_done = (write_ptr == read_ptr);

    always_ff @ (posedge clk) begin
        if (rst) begin
            write_ptr <= 6'd0;
            read_ptr <= 6'd0;
        end
        else begin
            if (clear) begin
                write_ptr <= 6'd0;
                read_ptr <= 6'd0;
            end
            else if (start_seq) begin
                write_ptr <= 6'd0;
            end
            else if (write_new_code) begin
                locations[write_ptr] <= code;
                write_ptr <= write_ptr + 6'd1;
            end
            else if (incr_index) begin
                read_ptr <= read_ptr + 6'd1;
            end
        end
    end

endmodule
