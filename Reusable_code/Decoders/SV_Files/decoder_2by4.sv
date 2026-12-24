`timescale 1ns/10ps
module decoder_2by4 (Out, Sel, Enable);
    output logic [3:0] Out;
    input logic [1:0] Sel;
    input logic Enable;
    logic NSel, Enable1, Enable2;

    not #0.05 NotSel (NSel, Sel[1]);

    and #0.05 e (Enable1, NSel, Enable);
    and #0.05 e1 (Enable2, Sel[1], Enable);

    decoder_1by2 D1 (Out[1:0], Sel[0], Enable1);
    decoder_1by2 D2 (Out[3:2], Sel[0], Enable2);

endmodule

module decoder_2by4_testbench;
    logic [3:0] Out;
    logic [1:0] Sel;
    logic Enable;

    decoder_2by4 dut (Out, Sel, Enable);   

    initial begin
    integer i;
	integer k;
	    for(k=0; k<2; k++) begin
		    for (i=0; i<4; i++) begin
                Sel = i; #1;
                Enable = k; #1;
		    end
	    end
    end
endmodule