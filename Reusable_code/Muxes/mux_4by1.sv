`timescale 1ns/10ps
`include "mux_construct.svh"
module mux_4by1 #(parameter WIDTH = 64) (out, in);
	output mux_pack out;
	input mux_pack in;
	mux_pack internal;
	
	not #0.05 not0 (internal.Not_Sel, Sel[1]);
	
	mux_2by1 #(WIDTH) m1 (internal.y1, in.Sel[0], in.D0, in.D1, internal.Not_Sel);
	mux_2by1 #(WIDTH) m2 (internal.y2, in.Sel[0], in.D2, in.D3, Sel[1]);
	
	// uses generate to pass all the bits to out
	genvar i;
	generate
		for(i = 0; i < WIDTH; i++) begin : Results
			or #0.05 temp (internal.Temp_Result[i], internal.y1[i], internal.y2[i]);
			and #0.05 result (out.Result[i], internal.Temp_Result[i], in.Enable)
		end
	endgenerate

endmodule 

module mux_4by1_testbench;
	parameter WIDTH = 64;
    logic [63:0] out;
    logic  [63:0] D0, D1, D2, D3;
    logic [1:0] Sel;
	
	mux_4by1 dut (out, Sel, D0, D1, D2, D3);
	
	integer k;
	initial begin
		for(k=0; k<4; k++) begin
				Sel = k;
				D0 = 64'd57;
				D1 = 64'd89;
				D2 = 64'd100;
				D3 = 64'd17;
				#1000;
		end
	end
endmodule 