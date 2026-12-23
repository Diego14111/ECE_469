`timescale 1ns/10ps
module mux_8by1 #(parameter WIDTH = 64) (Out, D0, D1, D2, D3, D4, D5, D6, D7, Sel, Enable);
    output logic [WIDTH-1:0] Out;
    input logic [WIDTH-1:0] D0, D1, D2, D3, D4, D5, D6, D7;
    input logic [2:0] Sel;
	input logic Enable;
	logic Not_Sel;
	logic [WIDTH-1:0] y1, y2;
	logic [WIDTH-1:0] Temp_Result;

	not #0.05 not0 (Not_Sel, Sel[2]);

	mux_4by1 #(WIDTH) m1 (y1, D0, D1, D2, D3, Sel[1:0], Not_Sel);
	mux_4by1 #(WIDTH) m2 (y2, D4, D5, D6, D7, Sel[1:0], Sel[2]);

	// uses generate to pass all the bits to out
	genvar i;
	generate
		for(i = 0; i < WIDTH; i++) begin : Results
			or #0.05 temp (Temp_Result[i], y1[i], y2[i]);
			and #0.05 result (Out[i], Temp_Result[i], Enable);
		end
	endgenerate

endmodule 

module mux_8by1_testbench;
    parameter WIDTH = 64;
	logic [WIDTH-1:0] Out;
	logic [WIDTH-1:0] D0, D1, D2, D3, D4, D5, D6, D7;
	logic [2:0] Sel;
	logic Enable;

    mux_8by1 #(.WIDTH(WIDTH)) dut (Out, D0, D1, D2, D3, D4, D5, D6, D7, Sel, Enable);	

    integer k;
    initial begin
        D0 = 64'd0;
        D1 = 64'd1;
		D2 = 64'd2;
		D3 = 64'd3;
		D4 = 64'd4;
		D5 = 64'd5;
		D6 = 64'd6;
		D7 = 64'd7;
        Enable = 1'b1;
        for (k = 0; k < 8; k++) begin
            Sel = k; #1;
        end
    end
endmodule 