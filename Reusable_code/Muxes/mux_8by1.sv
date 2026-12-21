`timescale 1ns/10ps
`include "mux_construct.svh"
module mux_8by1 #(parameter WIDTH = 64) (out, in);
	output mux_pack out;
	input mux_pack in;
	mux_pack internal;

	not #0.05 not0 (internal.Not_Sel, in.Sel[2]);

	mux_4by1 #(WIDTH) m1 (internal.y1, in.Sel[1:0], in.D0, in.D1, in.D2, in.D3, internal.Not_Sel);
	mux_4by1 #(WIDTH) m2 (internal.y2, in.Sel[1:0], in.D4, in.D5, in.D6, in.D7, in.Sel[2]);

	// uses generate to pass all the bits to out
	genvar i;
	generate
		for(i = 0; i < WIDTH; i++) begin : Results
			or #0.05 temp (internal.Temp_Result[i], internal.y1[i], internal.y2[i]);
			and #0.05 result (out.Result[i], internal.Temp_Result[i], in.Enable);
		end
	endgenerate

endmodule 

module mux_8by1_testbench;
	logic [63:0] ReadData;
	logic [2:0] ReadRegister;
	logic [7:0] [63:0] data_out;
	logic muxx;
	
	mux_8by1 dut (.ReadRegister, .data_out, .muxx, .ReadData);
	
	integer i;
	integer k;
	initial begin
		for(i=0; i<2; i++) begin
			muxx = i;
			for(k=0; k<8; k++) begin
				data_out[k] = k;
			end
			for(k=0; k<8; k++) begin
				ReadRegister = k;
			end
		end
	end
endmodule 
//Working
//vlog mux_8by1.sv
//vsim work.mux_8by1_testbench
//add wave *
//run -all