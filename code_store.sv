module code_store(input clk, input rst, input clear, input write_new_code, input [1:0] code, 
    input start_seq, input incr_index, output logic [1:0] cur_code, output logic seq_done,
    output logic [3:0] seq_leds);

    logic [1:0] locations [63:0];
    logic [5:0] write_ptr;
    logic [5:0] read_ptr;

    assign cur_code = locations[read_ptr];
    assign seq_done = (write_ptr == read_ptr);

    always_comb begin
        seq_leds = 4'b0000;
        if (write_new_code) begin
            case (code)
                2'b00: seq_leds = 4'b0001;
                2'b01: seq_leds = 4'b0010;
                2'b10: seq_leds = 4'b0100;
                2'b11: seq_leds = 4'b1000;
            endcase
        end
    end

    always_ff @(posedge clk) begin
        if (rst) begin
            write_ptr <= 6'd0;
            read_ptr <= 6'd0;
        end
        else if (clear) begin
            write_ptr <= 6'd0;
            read_ptr <= 6'd0;
        end
        else begin
            if (start_seq) read_ptr <= 6'd0;

            if (write_new_code) begin
                locations[write_ptr] <= code;
                write_ptr <= write_ptr + 6'd1;
            end

            if (incr_index) read_ptr <= read_ptr + 6'd1;
        end
    end
endmodule
