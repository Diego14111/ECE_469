`timescale 1ns/10ps
module mux_2by1 #(parameter WIDTH = 64) (Out, D0, D1, Sel, Enable);
    output logic [WIDTH-1:0] Out;
    input logic [WIDTH-1:0] D0, D1;
    input logic Sel, Enable;
	logic Not_Sel;
	logic [WIDTH-1:0] y1, y2;
	
	//control logic to set the logic to pick the out
	not #0.05 Sel0 (Not_Sel, Sel);
	
	//uses generate to set the bits into out
	genvar i;
	generate
		for(i = 0; i < WIDTH; i++) begin : Results
			and #0.05 Out0 (y1[i], Not_Sel, D0[i], Enable);
			and #0.05 Out1 (y2[i], Sel, D1[i], Enable);
			or #0.05 OrFinal (Out[i], y1[i], y2[i]);
		end
	endgenerate
	 
endmodule


module mux_2by1_testbench;
    parameter WIDTH = 64;
	logic [WIDTH-1:0] Out;
    logic [WIDTH-1:0] D0, D1;
    logic Sel, Enable;	

    mux_2by1 #(.WIDTH(WIDTH)) dut (Out, D0, D1, Sel, Enable);

    integer k;
    initial begin
        D0 = 64'd0;
        D1 = 64'd1;
        Enable = 1'b1;
        for (k = 0; k < 2; k++) begin
            Sel = k; #1;
        end
    end
endmodule