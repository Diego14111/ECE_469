`timescale 1ns/10ps
module Flip_Flop_For_Loop #(parameter WIDTH = 64) (out, in, reset, clk);
    output logic [WIDTH - 1:0] out;
    input logic [WIDTH - 1:0] in;
    input reset, clk;

    genvar i;
	generate
		for(i = 0; i < WIDTH ; i++) begin : FlipFlop
			D_FF inst (out[i], in[i], reset, clk);
		end
	endgenerate
endmodule