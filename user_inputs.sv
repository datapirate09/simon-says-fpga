module user_inputs(input clk, input rst, input c1, c2, c3, c4, 
    output logic out_c1, out_c2, out_c3, out_c4,
    output logic [3:0] player_leds);

    logic [3:0] inputs;
    logic [3:0] sync_out;
    logic [3:0] debounced_out;
    logic [3:0] outputs;
    assign inputs[0] = c1;
    assign inputs[1] = c2;
    assign inputs[2] = c3;
    assign inputs[3] = c4;
    
    assign out_c1 = outputs[0];
    assign out_c2 = outputs[1];
    assign out_c3 = outputs[2];
    assign out_c4 = outputs[3];

    assign player_leds = debounced_out;

    genvar i;
    for (i=0;i<4;i++) begin : user_input_gen_loop
        user_input_synchronizer uis(.clk(clk), .rst(rst), .user_in(inputs[i]), .user_out(sync_out[i]));
        user_input_debouncer uid(.clk(clk), .rst(rst), .user_in(sync_out[i]), .debounced_out(debounced_out[i]));
        user_input_pulse_detector uipd(.clk(clk), .rst(rst), .user_in(debounced_out[i]), .pulse_out(outputs[i]));
    end

endmodule
