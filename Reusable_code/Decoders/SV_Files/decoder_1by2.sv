`timescale 1ns/10ps
module decoder_1by2 (Out, Sel, Enable);
    output logic [1:0] Out;
    input logic Sel, Enable;
    logic NSel;

    not #0.05 NotSel (NSel, Sel);

    and #0.05 Out0 (Out[0], NSel, Enable);
    and #0.05 Out1 (Out[1], Sel, Enable);

endmodule

module decoder_1by2_testbench;
    logic [1:0] Out;
    logic Sel, Enable;

    decoder_1by2 dut (Out, Sel, Enable); 

    initial begin
    integer i;
	integer k;
	    for(k=0; k<2; k++) begin
		    for (i=0; i<2; i++) begin
			    Sel = i; #1;
			    Enable = k; #1;
		    end
	    end
    end
endmodule
