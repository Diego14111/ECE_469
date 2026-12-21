`timescale 1ns/10ps
`include "mux_construct.svh"
module mux_2by1 #(parameter WIDTH = 64) (out, in);
	output mux_pack out;
	input mux_pack in;
	mux_pack internal;
	
	//control logic to set the logic to pick the out
	not #0.05 Sel0 (internal.Not_Sel, in.Sel);
	
	//uses generate to set the bits into out
	genvar i;
	generate
		for(i = 0; i < WIDTH; i++) begin : Results
			and #0.05 Out0 (internal.y1[i], internal.Not_Sel, in.D0[i], in.Enable);
			and #0.05 Out1 (internal.y2[i], in.Sel, in.D1[i], in.Enable);
			or #0.05 OrFinal (out.Result[i], internal.y1[i], internal.y2[i]);
		end
	endgenerate
	 
endmodule

module mux_2by1_testbench;
	parameter WIDTH = 64;
    logic [WIDTH - 1:0] out;
	 logic Sel, Enable;
    logic [WIDTH - 1:0] D0, D1;
	
	mux_2by1 dut (out, Sel, D0, D1, Enable);
	
	integer k;
	initial begin
	Enable = 1;
	#300
		for(k=0; k<2; k++) begin
				Sel = k;
				D0 = 64'd57;
				D1 = 64'd89;
				#300;
		end
	end
endmodule 